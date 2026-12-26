// ===================================================================
// Cloudflare Worker: tests.js
// Bộ test môn học — Phân quyền nghiêm ngặt & chống rò rỉ dữ liệu
// - admin / ultra / pro: không giới hạn
// - vip: 10 câu/ngày (theo múi giờ Việt Nam UTC+7)
// - free (hoặc role lạ): 3 câu/ngày
// ===================================================================
import { corsHeaders } from './index.js';

const ROLE_DAILY_TEST_LIMIT = {
  admin: null,
  ultra: null,
  pro:   null,
  vip:   10,
  free:  3,
};

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const VALID_DIFFS = new Set(['basic', 'medium', 'expert']);
const VALID_TYPES = new Set(['single', 'multi', 'true_false']);

function json(body, status = 200) {
  return new Response(JSON.stringify(body), { status, headers: corsHeaders() });
}

function getVietnamDate() {
  return new Date(Date.now() + 7 * 60 * 60 * 1000).toISOString().split('T')[0];
}

function isUuid(v) {
  return typeof v === 'string' && UUID_RE.test(v.trim());
}

function normalizeKeys(keys) {
  const arr = Array.isArray(keys) ? keys : (keys != null ? [keys] : []);
  return [...new Set(
    arr
      .map(k => String(k ?? '').trim().toUpperCase())
      .filter(Boolean)
  )].sort();
}

function keysEqual(a, b) {
  if (a.length !== b.length) return false;
  for (let i = 0; i < a.length; i++) {
    if (a[i] !== b[i]) return false;
  }
  return true;
}

function normalizeOptions(rawOpts) {
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  let list = [];
  if (Array.isArray(rawOpts)) {
    list = rawOpts.map((item, idx) => {
      if (item && typeof item === 'object' && !Array.isArray(item)) {
        const key = String(item.key ?? item.label ?? letters[idx] ?? String(idx + 1)).trim().toUpperCase();
        const text = String(item.text ?? item.value ?? item.content ?? '').trim();
        return { key, text };
      }
      return {
        key: letters[idx] || String(idx + 1),
        text: String(item ?? '').trim(),
      };
    });
  } else if (rawOpts && typeof rawOpts === 'object') {
    list = Object.entries(rawOpts).map(([k, v]) => ({
      key: String(k).trim().toUpperCase(),
      text: String(v ?? '').trim(),
    }));
  }

  const seen = new Set();
  const clean = [];
  for (const opt of list) {
    if (!opt.key || !opt.text) continue;
    if (seen.has(opt.key)) return { error: `Trùng đáp án "${opt.key}".` };
    seen.add(opt.key);
    clean.push(opt);
  }
  if (clean.length < 2) {
    return { error: 'Cần ít nhất 2 phương án trả lời hợp lệ.' };
  }
  return { options: clean };
}

function normalizeQuestionInput(raw) {
  if (!raw || typeof raw !== 'object') {
    return { error: 'Dữ liệu câu hỏi không hợp lệ.' };
  }
  const stem = String(raw.stem ?? raw.question ?? '').trim();
  if (!stem) return { error: 'Thiếu nội dung câu hỏi (stem).' };

  const optRes = normalizeOptions(raw.options);
  if (optRes.error) return { error: optRes.error };
  const options = optRes.options;
  const optionKeySet = new Set(options.map(o => o.key));

  let rawCorrect = raw.correct_keys ?? raw.correct ?? raw.answer ?? raw.correct_answer;
  if (typeof rawCorrect === 'string') {
    rawCorrect = rawCorrect.split(/[,;\s]+/).filter(Boolean);
  }
  const correct_keys = normalizeKeys(rawCorrect);
  if (!correct_keys.length) {
    return { error: 'Thiếu đáp án đúng (correct_keys).' };
  }
  for (const k of correct_keys) {
    if (!optionKeySet.has(k)) {
      return { error: `Đáp án đúng "${k}" không có trong danh sách options.` };
    }
  }

  const requestedType = String(raw.question_type ?? '').trim().toLowerCase();
  let question_type;
  if (correct_keys.length > 1) {
    question_type = 'multi';
  } else if (VALID_TYPES.has(requestedType) && requestedType !== 'multi') {
    question_type = requestedType;
  } else {
    question_type = 'single';
  }

  const rawDiff = String(raw.difficulty ?? 'medium').trim().toLowerCase();
  let difficulty = 'medium';
  if (VALID_DIFFS.has(rawDiff)) {
    difficulty = rawDiff;
  } else if (rawDiff === 'easy' || rawDiff === 'cơ bản' || rawDiff === 'co ban') {
    difficulty = 'basic';
  } else if (rawDiff === 'hard' || rawDiff === 'chuyên gia' || rawDiff === 'chuyen gia' || rawDiff === 'khó' || rawDiff === 'kho') {
    difficulty = 'expert';
  }

  let exam_year = null;
  if (raw.exam_year !== undefined && raw.exam_year !== null && String(raw.exam_year).trim() !== '') {
    const parsedYear = parseInt(String(raw.exam_year).trim(), 10);
    if (!Number.isFinite(parsedYear) || parsedYear < 1990 || parsedYear > 2100) {
      return { error: `Năm thi không hợp lệ: "${raw.exam_year}".` };
    }
    exam_year = parsedYear;
  }

  const tags = Array.isArray(raw.tags)
    ? [...new Set(raw.tags.map(t => String(t ?? '').trim()).filter(Boolean))]
    : (typeof raw.tags === 'string'
      ? [...new Set(raw.tags.split(',').map(t => t.trim()).filter(Boolean))]
      : []);

  return {
    data: {
      question_code: String(raw.question_code ?? raw.code ?? '').trim(),
      question_type,
      stem,
      options,
      correct_keys,
      explanation: String(raw.explanation ?? '').trim(),
      source_note: String(raw.source_note ?? raw.source ?? '').trim(),
      chapter: String(raw.chapter ?? '').trim(),
      exam_year,
      difficulty,
      tags,
      is_active: raw.is_active === false ? false : true,
    }
  };
}

export async function handleTests(request, env) {
  if (request.method !== 'POST') {
    return json({ error: 'Method not allowed' }, 405);
  }

  const SUPABASE_URL     = env.SUPABASE_URL;
  const SUPABASE_SVC_KEY = env.SUPABASE_SERVICE_KEY;

  const sb = (path, opts = {}) => fetch(`${SUPABASE_URL}${path}`, {
    ...opts,
    headers: {
      'Authorization': `Bearer ${SUPABASE_SVC_KEY}`,
      'apikey': SUPABASE_SVC_KEY,
      'Content-Type': 'application/json',
      ...(opts.headers || {})
    }
  });

  // ── 1. Xác thực JWT người dùng ───────────────────────────────────
  const authHeader = request.headers.get('Authorization') || '';
  const userToken  = authHeader.replace('Bearer ', '').trim();
  if (!userToken) return json({ error: 'Chưa đăng nhập' }, 401);

  let userId;
  try {
    const r = await fetch(`${SUPABASE_URL}/auth/v1/user`, {
      headers: { 'Authorization': `Bearer ${userToken}`, 'apikey': SUPABASE_SVC_KEY }
    });
    if (!r.ok) return json({ error: 'Phiên đăng nhập hết hạn, vui lòng đăng nhập lại' }, 401);
    userId = (await r.json()).id;
    if (!isUuid(userId)) return json({ error: 'Phiên đăng nhập không hợp lệ' }, 401);
  } catch {
    return json({ error: 'Lỗi xác thực' }, 401);
  }

  // ── 2. Kiểm tra profile & role phía server ───────────────────────
  let profile;
  try {
    const r = await sb(`/rest/v1/profiles?id=eq.${userId}&select=id,role,is_active`);
    if (!r.ok) return json({ error: 'Lỗi server' }, 500);
    profile = (await r.json())[0];
  } catch {
    return json({ error: 'Lỗi server' }, 500);
  }

  if (!profile)           return json({ error: 'Tài khoản không tồn tại' }, 403);
  if (!profile.is_active) return json({ error: 'Tài khoản đã bị vô hiệu hóa. Liên hệ admin.' }, 403);

  const role = String(profile.role || 'free').trim().toLowerCase();
  const dailyLimit = Object.prototype.hasOwnProperty.call(ROLE_DAILY_TEST_LIMIT, role)
    ? ROLE_DAILY_TEST_LIMIT[role]
    : 3; // Role lạ luôn fallback về free (3 câu/ngày), tuyệt đối không mở full
  const today = getVietnamDate();

  const buildQuota = (usedToday = 0) => ({
    role,
    is_unlimited: dailyLimit === null,
    daily_limit: dailyLimit,
    used_today: Number(usedToday) || 0,
    remaining_today: dailyLimit === null ? null : Math.max(0, dailyLimit - (Number(usedToday) || 0)),
    reset_date: today,
  });

  // Helper cập nhật tiến độ học tập của user (service_role)
  async function recordProgress(questionId, selectedKeys, isCorrect) {
    const nowIso = new Date().toISOString();
    const curRes = await sb(
      `/rest/v1/test_user_progress?user_id=eq.${userId}&question_id=eq.${questionId}&select=attempts_count,correct_count`
    );
    const cur = curRes.ok ? (await curRes.json())[0] : null;
    if (cur) {
      await sb(`/rest/v1/test_user_progress?user_id=eq.${userId}&question_id=eq.${questionId}`, {
        method: 'PATCH',
        headers: { 'Prefer': 'return=minimal' },
        body: JSON.stringify({
          last_selected_keys: selectedKeys,
          last_is_correct: isCorrect,
          attempts_count: (cur.attempts_count || 0) + 1,
          correct_count: (cur.correct_count || 0) + (isCorrect ? 1 : 0),
          last_attempted_at: nowIso,
        })
      });
    } else {
      await sb(`/rest/v1/test_user_progress`, {
        method: 'POST',
        headers: { 'Prefer': 'return=minimal' },
        body: JSON.stringify({
          user_id: userId,
          question_id: questionId,
          last_selected_keys: selectedKeys,
          last_is_correct: isCorrect,
          attempts_count: 1,
          correct_count: isCorrect ? 1 : 0,
          last_attempted_at: nowIso,
        })
      });
    }

    if (dailyLimit !== null) {
      await sb(
        `/rest/v1/test_daily_unlocks?user_id=eq.${userId}&usage_date=eq.${today}&question_id=eq.${questionId}`,
        {
          method: 'PATCH',
          headers: { 'Prefer': 'return=minimal' },
          body: JSON.stringify({
            answered_at: nowIso,
            selected_keys: selectedKeys,
            is_correct: isCorrect,
          })
        }
      );
    }
  }

  let body;
  try { body = await request.json(); }
  catch { return json({ error: 'Invalid JSON body' }, 400); }

  const action = String(body?.action || '').trim();

  // =================================================================
  // STUDENT ACTIONS
  // =================================================================

  // ── ACTION: list_subjects ────────────────────────────────────────
  if (action === 'list_subjects') {
    const r = await sb(`/rest/v1/rpc/get_test_subjects_summary`, {
      method: 'POST',
      body: JSON.stringify({ p_user_id: userId, p_usage_date: today })
    });
    if (!r.ok) {
      const errText = await r.text().catch(() => '');
      console.error('get_test_subjects_summary failed:', r.status, errText);
      return json({ error: 'Chưa khởi tạo cơ sở dữ liệu Bộ test môn học hoặc lỗi kết nối.' }, 500);
    }
    const payload = await r.json();
    return json({
      subjects: payload?.subjects || [],
      quota: buildQuota(payload?.used_today || 0),
    });
  }

  // ── ACTION: start_session ────────────────────────────────────────
  if (action === 'start_session') {
    const subjectId = String(body?.subject_id || '').trim();
    if (!isUuid(subjectId)) return json({ error: 'Mã môn học không hợp lệ.' }, 400);

    const requestedCount = parseInt(body?.count, 10) || (dailyLimit === null ? 20 : dailyLimit);
    const chapter = body?.chapter && body.chapter !== 'all' ? String(body.chapter).trim() : null;
    const difficulty = body?.difficulty && body.difficulty !== 'all' ? String(body.difficulty).trim() : null;
    const examYear = body?.exam_year && body.exam_year !== 'all'
      ? (parseInt(String(body.exam_year), 10) || null)
      : null;
    const filterMode = ['all', 'unseen', 'wrong'].includes(body?.filter_mode) ? body.filter_mode : 'all';
    const orderMode = ['random', 'sequential'].includes(body?.order_mode) ? body.order_mode : 'random';

    const r = await sb(`/rest/v1/rpc/claim_test_questions`, {
      method: 'POST',
      body: JSON.stringify({
        p_user_id: userId,
        p_usage_date: today,
        p_subject_id: subjectId,
        p_requested_count: requestedCount,
        p_daily_limit: dailyLimit,
        p_chapter: chapter,
        p_difficulty: difficulty,
        p_exam_year: examYear,
        p_filter_mode: dailyLimit === null ? filterMode : 'all',
        p_order_mode: dailyLimit === null ? orderMode : 'random',
      })
    });
    if (!r.ok) {
      const errText = await r.text().catch(() => '');
      console.error('claim_test_questions failed:', r.status, errText);
      return json({ error: 'Không thể lấy câu hỏi lúc này. Vui lòng thử lại.' }, 500);
    }

    const payload = await r.json();
    const usedToday = Number(payload?.used_today || 0);
    const questions = Array.isArray(payload?.questions) ? payload.questions : [];
    const quota = buildQuota(usedToday);

    if (dailyLimit !== null && questions.length === 0 && usedToday >= dailyLimit) {
      return json({
        error: `Bạn đã dùng hết ${dailyLimit}/${dailyLimit} câu test hôm nay (${role.toUpperCase()}). Hãy quay lại vào ngày mai hoặc ôn lại các câu đã mở.`,
        quota,
        can_review_today: true,
      }, 429);
    }

    return json({ questions, quota });
  }

  // ── ACTION: get_today_unlocked ───────────────────────────────────
  if (action === 'get_today_unlocked') {
    const subjectId = body?.subject_id ? String(body.subject_id).trim() : null;
    if (subjectId && !isUuid(subjectId)) return json({ error: 'Mã môn học không hợp lệ.' }, 400);

    const r = await sb(`/rest/v1/rpc/get_today_unlocked_questions`, {
      method: 'POST',
      body: JSON.stringify({
        p_user_id: userId,
        p_usage_date: today,
        p_subject_id: subjectId,
      })
    });
    if (!r.ok) {
      return json({ error: 'Không thể tải danh sách câu đã mở hôm nay.' }, 500);
    }
    const payload = await r.json();
    return json({
      questions: payload?.questions || [],
      quota: buildQuota(payload?.used_today || 0),
    });
  }

  // ── ACTION: grade_answer ─────────────────────────────────────────
  if (action === 'grade_answer') {
    const questionId = String(body?.question_id || '').trim();
    if (!isUuid(questionId)) return json({ error: 'Mã câu hỏi không hợp lệ.' }, 400);

    const selectedKeys = normalizeKeys(body?.selected_keys);
    if (!selectedKeys.length) return json({ error: 'Bạn chưa chọn đáp án.' }, 400);

    // Zero-leak: tài khoản free/vip CHỈ được chấm & xem đáp án của câu đã unlock hôm nay
    if (dailyLimit !== null) {
      const uRes = await sb(
        `/rest/v1/test_daily_unlocks?user_id=eq.${userId}&usage_date=eq.${today}&question_id=eq.${questionId}&select=question_id`
      );
      if (!uRes.ok) return json({ error: 'Lỗi kiểm tra quyền truy cập câu hỏi.' }, 500);
      const rows = await uRes.json();
      if (!rows.length) {
        return json({ error: 'Bạn không có quyền truy cập đáp án câu hỏi này.' }, 403);
      }
    }

    const qRes = await sb(
      `/rest/v1/test_questions?id=eq.${questionId}&select=id,correct_keys,explanation,source_note`
    );
    if (!qRes.ok) return json({ error: 'Lỗi tải đáp án.' }, 500);
    const q = (await qRes.json())[0];
    if (!q) return json({ error: 'Câu hỏi không tồn tại.' }, 404);

    const correctKeys = normalizeKeys(q.correct_keys);
    const isCorrect = keysEqual(selectedKeys, correctKeys);

    try { await recordProgress(questionId, selectedKeys, isCorrect); }
    catch (e) { console.error('recordProgress error:', e); }

    return json({
      question_id: questionId,
      is_correct: isCorrect,
      selected_keys: selectedKeys,
      correct_keys: correctKeys,
      explanation: q.explanation || '',
      source_note: q.source_note || '',
    });
  }

  // ── ACTION: grade_batch ──────────────────────────────────────────
  if (action === 'grade_batch') {
    const rawAnswers = Array.isArray(body?.answers) ? body.answers : [];
    if (!rawAnswers.length || rawAnswers.length > 200) {
      return json({ error: 'Danh sách bài làm không hợp lệ (1–200 câu).' }, 400);
    }

    const dedupMap = new Map();
    for (const item of rawAnswers) {
      const qid = String(item?.question_id || '').trim();
      if (!isUuid(qid)) return json({ error: 'Có mã câu hỏi không hợp lệ trong bài nộp.' }, 400);
      dedupMap.set(qid, normalizeKeys(item?.selected_keys));
    }
    const qIds = [...dedupMap.keys()];
    const inList = qIds.join(','); // Đã kiểm tra UUID nghiêm ngặt ở trên

    if (dailyLimit !== null) {
      const uRes = await sb(
        `/rest/v1/test_daily_unlocks?user_id=eq.${userId}&usage_date=eq.${today}&question_id=in.(${inList})&select=question_id`
      );
      if (!uRes.ok) return json({ error: 'Lỗi kiểm tra quyền truy cập.' }, 500);
      const unlocked = await uRes.json();
      const unlockedSet = new Set(unlocked.map(u => u.question_id));
      for (const qid of qIds) {
        if (!unlockedSet.has(qid)) {
          return json({ error: 'Phát hiện câu hỏi chưa được mở khóa trong ngày.' }, 403);
        }
      }
    }

    const qRes = await sb(
      `/rest/v1/test_questions?id=in.(${inList})&select=id,correct_keys,explanation,source_note`
    );
    if (!qRes.ok) return json({ error: 'Lỗi chấm bài.' }, 500);
    const qRows = await qRes.json();
    const qMap = new Map(qRows.map(q => [q.id, q]));

    let score = 0;
    const results = [];
    for (const qid of qIds) {
      const q = qMap.get(qid);
      if (!q) continue;
      const selectedKeys = dedupMap.get(qid) || [];
      const correctKeys = normalizeKeys(q.correct_keys);
      const isCorrect = selectedKeys.length > 0 && keysEqual(selectedKeys, correctKeys);
      if (isCorrect) score++;
      results.push({
        question_id: qid,
        is_correct: isCorrect,
        selected_keys: selectedKeys,
        correct_keys: correctKeys,
        explanation: q.explanation || '',
        source_note: q.source_note || '',
      });
    }

    // Lưu tiến độ tuần tự có giới hạn (chỉ với câu có chọn đáp án)
    await Promise.all(
      results
        .filter(res => res.selected_keys.length > 0)
        .map(res => recordProgress(res.question_id, res.selected_keys, res.is_correct).catch(() => {}))
    );

    const total = results.length;
    return json({
      score,
      total,
      percentage: total > 0 ? Math.round((score / total) * 100) : 0,
      results,
    });
  }

  // =================================================================
  // ADMIN-ONLY ACTIONS
  // =================================================================
  if (role !== 'admin') {
    return json({ error: 'Chỉ admin mới có quyền thực hiện thao tác này.' }, 403);
  }

  // ── ACTION: admin_list_subjects ──────────────────────────────────
  if (action === 'admin_list_subjects') {
    const [subRes, qRes] = await Promise.all([
      sb(`/rest/v1/test_subjects?select=*&order=sort_order.asc,name.asc`),
      sb(`/rest/v1/test_questions?select=subject_id,is_active`)
    ]);
    if (!subRes.ok) return json({ error: 'Không thể tải danh sách môn học.' }, 500);
    const subjects = await subRes.json();
    const qRows = qRes.ok ? await qRes.json() : [];
    const totalMap = {};
    const activeMap = {};
    for (const q of qRows) {
      totalMap[q.subject_id] = (totalMap[q.subject_id] || 0) + 1;
      if (q.is_active) activeMap[q.subject_id] = (activeMap[q.subject_id] || 0) + 1;
    }
    return json({
      subjects: subjects.map(s => ({
        ...s,
        total_questions: totalMap[s.id] || 0,
        active_questions: activeMap[s.id] || 0,
      }))
    });
  }

  // ── ACTION: admin_save_subject ───────────────────────────────────
  if (action === 'admin_save_subject') {
    const s = body?.subject || body || {};
    const id = s.id ? String(s.id).trim() : '';
    const code = String(s.code || '').trim().toUpperCase().replace(/\s+/g, '_');
    const name = String(s.name || '').trim();
    const description = String(s.description || '').trim();
    const sort_order = parseInt(s.sort_order, 10) || 0;
    const is_active = s.is_active === false ? false : true;

    if (!code || !name) return json({ error: 'Cần nhập mã môn học và tên môn học.' }, 400);

    const payload = {
      code,
      name,
      description,
      sort_order,
      is_active,
      updated_at: new Date().toISOString(),
    };

    let r;
    if (id) {
      if (!isUuid(id)) return json({ error: 'ID môn học không hợp lệ.' }, 400);
      r = await sb(`/rest/v1/test_subjects?id=eq.${id}`, {
        method: 'PATCH',
        headers: { 'Prefer': 'return=representation' },
        body: JSON.stringify(payload),
      });
    } else {
      r = await sb(`/rest/v1/test_subjects`, {
        method: 'POST',
        headers: { 'Prefer': 'return=representation' },
        body: JSON.stringify({ ...payload, created_by: userId }),
      });
    }
    if (!r.ok) {
      const err = await r.json().catch(() => ({}));
      return json({ error: err.message || 'Lưu môn học thất bại (có thể trùng mã môn).' }, 400);
    }
    const saved = (await r.json())[0];
    return json({ success: true, subject: saved });
  }

  // ── ACTION: admin_delete_subject ─────────────────────────────────
  if (action === 'admin_delete_subject') {
    const id = String(body?.id || '').trim();
    if (!isUuid(id)) return json({ error: 'ID môn học không hợp lệ.' }, 400);
    const r = await sb(`/rest/v1/test_subjects?id=eq.${id}`, {
      method: 'DELETE',
      headers: { 'Prefer': 'return=minimal' },
    });
    if (!r.ok) return json({ error: 'Xóa môn học thất bại.' }, 400);
    return json({ success: true });
  }

  // ── ACTION: admin_list_questions ─────────────────────────────────
  if (action === 'admin_list_questions') {
    const subjectId = String(body?.subject_id || '').trim();
    if (!isUuid(subjectId)) return json({ error: 'ID môn học không hợp lệ.' }, 400);
    const limit = Math.min(Math.max(1, parseInt(body?.limit, 10) || 30), 200);
    const offset = Math.max(0, parseInt(body?.offset, 10) || 0);
    const search = String(body?.search || '').trim();
    const chapter = String(body?.chapter || '').trim();
    const difficulty = String(body?.difficulty || '').trim();

    let query = `/rest/v1/test_questions?subject_id=eq.${subjectId}&select=*&order=question_code.asc,created_at.desc&limit=${limit}&offset=${offset}`;
    if (chapter && chapter !== 'all') query += `&chapter=eq.${encodeURIComponent(chapter)}`;
    if (difficulty && difficulty !== 'all' && VALID_DIFFS.has(difficulty)) query += `&difficulty=eq.${difficulty}`;
    if (search) {
      const safe = search.replace(/[(),]/g, ' ').trim();
      if (safe) {
        const pattern = `*${safe}*`;
        query += `&or=(stem.ilike.${encodeURIComponent(pattern)},question_code.ilike.${encodeURIComponent(pattern)},chapter.ilike.${encodeURIComponent(pattern)})`;
      }
    }

    const r = await sb(query, { headers: { 'Prefer': 'count=exact' } });
    if (!r.ok) return json({ error: 'Không thể tải danh sách câu hỏi.' }, 500);
    const contentRange = r.headers.get('content-range') || '';
    const totalMatch = contentRange.match(/\/(\d+)$/);
    const questions = await r.json();
    return json({
      questions,
      total: totalMatch ? parseInt(totalMatch[1], 10) : questions.length,
      limit,
      offset,
    });
  }

  // ── ACTION: admin_save_question ──────────────────────────────────
  if (action === 'admin_save_question') {
    const raw = body?.question || body || {};
    const id = raw.id ? String(raw.id).trim() : '';
    const subjectId = String(raw.subject_id || body?.subject_id || '').trim();
    if (!isUuid(subjectId)) return json({ error: 'ID môn học không hợp lệ.' }, 400);

    const norm = normalizeQuestionInput(raw);
    if (norm.error) return json({ error: norm.error }, 400);

    const payload = {
      ...norm.data,
      subject_id: subjectId,
      updated_at: new Date().toISOString(),
    };

    let r;
    if (id) {
      if (!isUuid(id)) return json({ error: 'ID câu hỏi không hợp lệ.' }, 400);
      r = await sb(`/rest/v1/test_questions?id=eq.${id}`, {
        method: 'PATCH',
        headers: { 'Prefer': 'return=representation' },
        body: JSON.stringify(payload),
      });
    } else {
      r = await sb(`/rest/v1/test_questions`, {
        method: 'POST',
        headers: { 'Prefer': 'return=representation' },
        body: JSON.stringify({ ...payload, created_by: userId }),
      });
    }
    if (!r.ok) {
      const err = await r.json().catch(() => ({}));
      return json({ error: err.message || 'Lưu câu hỏi thất bại (có thể trùng mã câu).' }, 400);
    }
    const saved = (await r.json())[0];
    return json({ success: true, question: saved });
  }

  // ── ACTION: admin_delete_question ────────────────────────────────
  if (action === 'admin_delete_question') {
    const rawIds = Array.isArray(body?.ids) ? body.ids : (body?.id ? [body.id] : []);
    const ids = [...new Set(rawIds.map(x => String(x || '').trim()).filter(isUuid))];
    if (!ids.length) return json({ error: 'Thiếu ID câu hỏi hợp lệ.' }, 400);
    const r = await sb(`/rest/v1/test_questions?id=in.(${ids.join(',')})`, {
      method: 'DELETE',
      headers: { 'Prefer': 'return=minimal' },
    });
    if (!r.ok) return json({ error: 'Xóa câu hỏi thất bại.' }, 400);
    return json({ success: true, deleted: ids.length });
  }

  // ── ACTION: admin_import_questions ───────────────────────────────
  if (action === 'admin_import_questions') {
    let subjectId = body?.subject_id ? String(body.subject_id).trim() : '';
    const subjectMeta = body?.subject && typeof body.subject === 'object' ? body.subject : null;
    const rawQuestions = Array.isArray(body?.questions) ? body.questions : [];

    if (!rawQuestions.length) return json({ error: 'Danh sách câu hỏi trống.' }, 400);
    if (rawQuestions.length > 1000) return json({ error: 'Tối đa 1000 câu mỗi lần nhập.' }, 400);

    // Tự động tìm hoặc tạo môn học nếu JSON có khóa `subject`
    if (!subjectId && subjectMeta?.code && subjectMeta?.name) {
      const code = String(subjectMeta.code).trim().toUpperCase().replace(/\s+/g, '_');
      const findRes = await sb(`/rest/v1/test_subjects?code=eq.${encodeURIComponent(code)}&select=id`);
      const found = findRes.ok ? (await findRes.json())[0] : null;
      if (found?.id) {
        subjectId = found.id;
      } else {
        const createRes = await sb(`/rest/v1/test_subjects`, {
          method: 'POST',
          headers: { 'Prefer': 'return=representation' },
          body: JSON.stringify({
            code,
            name: String(subjectMeta.name).trim(),
            description: String(subjectMeta.description || '').trim(),
            sort_order: parseInt(subjectMeta.sort_order, 10) || 0,
            is_active: true,
            created_by: userId,
          })
        });
        if (!createRes.ok) {
          const err = await createRes.json().catch(() => ({}));
          return json({ error: err.message || 'Không thể tự tạo môn học từ JSON.' }, 400);
        }
        subjectId = (await createRes.json())[0]?.id || '';
      }
    }

    if (!isUuid(subjectId)) {
      return json({ error: 'Vui lòng chọn môn học đích hoặc khai báo subject { code, name } trong JSON.' }, 400);
    }

    const errors = [];
    const withCodeMap = new Map();
    const withoutCode = [];
    const nowIso = new Date().toISOString();

    rawQuestions.forEach((raw, idx) => {
      const norm = normalizeQuestionInput(raw);
      if (norm.error) {
        if (errors.length < 30) errors.push(`Câu #${idx + 1}: ${norm.error}`);
        return;
      }
      const row = {
        ...norm.data,
        subject_id: subjectId,
        created_by: userId,
        updated_at: nowIso,
      };
      if (row.question_code) {
        withCodeMap.set(row.question_code, row);
      } else {
        withoutCode.push(row);
      }
    });

    const withCode = [...withCodeMap.values()];
    let imported = 0;
    let updated = 0;

    // 1. Với câu có question_code: kiểm tra mã đã tồn tại trong môn để update/insert
    if (withCode.length) {
      const existingRes = await sb(
        `/rest/v1/test_questions?subject_id=eq.${subjectId}&question_code=neq.&select=id,question_code`
      );
      const existingRows = existingRes.ok ? await existingRes.json() : [];
      const existingMap = new Map(existingRows.map(e => [e.question_code, e.id]));

      const toInsert = [];
      const toUpdate = [];
      for (const row of withCode) {
        const existingId = existingMap.get(row.question_code);
        if (existingId) toUpdate.push({ id: existingId, row });
        else toInsert.push(row);
      }

      for (let i = 0; i < toInsert.length; i += 50) {
        const batch = toInsert.slice(i, i + 50);
        const r = await sb(`/rest/v1/test_questions`, {
          method: 'POST',
          headers: { 'Prefer': 'return=minimal' },
          body: JSON.stringify(batch),
        });
        if (!r.ok) {
          const err = await r.json().catch(() => ({}));
          errors.push(`Lỗi lưu lô câu có mã (${i + 1}–${i + batch.length}): ${err.message || r.status}`);
        } else {
          imported += batch.length;
        }
      }

      for (let i = 0; i < toUpdate.length; i += 20) {
        const chunk = toUpdate.slice(i, i + 20);
        const results = await Promise.all(
          chunk.map(({ id, row }) => {
            const patchData = { ...row };
            delete patchData.created_by;
            return sb(`/rest/v1/test_questions?id=eq.${id}`, {
              method: 'PATCH',
              headers: { 'Prefer': 'return=minimal' },
              body: JSON.stringify(patchData),
            });
          })
        );
        for (const res of results) {
          if (res.ok) updated++;
          else errors.push(`Lỗi cập nhật 1 câu đã có mã (HTTP ${res.status}).`);
        }
      }
    }

    // 2. Với câu không có question_code: insert theo lô 50
    for (let i = 0; i < withoutCode.length; i += 50) {
      const batch = withoutCode.slice(i, i + 50);
      const r = await sb(`/rest/v1/test_questions`, {
        method: 'POST',
        headers: { 'Prefer': 'return=minimal' },
        body: JSON.stringify(batch),
      });
      if (!r.ok) {
        const err = await r.json().catch(() => ({}));
        errors.push(`Lỗi lưu lô câu không mã (${i + 1}–${i + batch.length}): ${err.message || r.status}`);
      } else {
        imported += batch.length;
      }
    }

    const skipped = rawQuestions.length - imported - updated;
    return json({
      success: true,
      subject_id: subjectId,
      imported,
      updated,
      skipped: Math.max(0, skipped),
      errors,
    });
  }

  // ── ACTION: admin_export_subject ─────────────────────────────────
  if (action === 'admin_export_subject') {
    const subjectId = String(body?.subject_id || '').trim();
    if (!isUuid(subjectId)) return json({ error: 'ID môn học không hợp lệ.' }, 400);
    const [subRes, qRes] = await Promise.all([
      sb(`/rest/v1/test_subjects?id=eq.${subjectId}&select=code,name,description,sort_order`),
      sb(`/rest/v1/test_questions?subject_id=eq.${subjectId}&select=question_code,question_type,stem,options,correct_keys,explanation,source_note,chapter,exam_year,difficulty,tags,is_active&order=question_code.asc,created_at.asc`)
    ]);
    if (!subRes.ok || !qRes.ok) return json({ error: 'Xuất dữ liệu môn học thất bại.' }, 500);
    const subject = (await subRes.json())[0];
    if (!subject) return json({ error: 'Không tìm thấy môn học.' }, 404);
    const questions = await qRes.json();
    return json({ subject, questions });
  }

  return json({ error: `Unknown action: ${action}` }, 400);
}
