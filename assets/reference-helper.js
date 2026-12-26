// medsimproM S2.3 Reference Helper (UMD: browser window.MedSimRef + Node module.exports)
// Core engine mirrors assets/reference.mjs v1.0.0 verbatim.
(function (root, factory) {
  if (typeof module === 'object' && module.exports) {
    module.exports = factory();
  } else {
    root.MedSimRef = factory();
  }
})(typeof globalThis !== 'undefined' ? globalThis : (typeof window !== 'undefined' ? window : this), function () {
  'use strict';

  // ══════════════════════════════════════════════════════════════════
  // 1. CORE ENGINE (100% parity with assets/reference.mjs)
  // ══════════════════════════════════════════════════════════════════
  function date(s) {
    if (typeof s !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(s)) return null;
    const d = new Date(s + 'T00:00:00Z');
    return Number.isFinite(+d) && d.toISOString().slice(0, 10) === s ? d : null;
  }

  function edge(d, x) {
    if (!x) return Infinity;
    const n = Number(x.slice(0, -1));
    const u = x.slice(-1);
    if (u === 'd') return +d + n * 86400000;
    const m = d.getUTCMonth() + n * (u === 'y' ? 12 : 1);
    const y = d.getUTCFullYear();
    return Date.UTC(y, m, Math.min(d.getUTCDate(), new Date(Date.UTC(y, m + 1, 0)).getUTCDate()));
  }

  function eligible(db, id, p = {}) {
    const birth = date(p.birth);
    const at = date(p.at);
    if (!birth || !at || at < birth || p.pregnant || p.preterm || !['M', 'F', '*', undefined].includes(p.sex)) return [];
    return db.records.filter(r => {
      if (r.id !== id || !(r.sex === '*' || r.sex === p.sex)) return false;
      const [a, b] = r.age.split(':');
      return at >= edge(birth, a) && at < edge(birth, b);
    }).sort((a, b) => db.sources[a.source].rank - db.sources[b.source].rank);
  }

  function resolve(db, id, p = {}, source) {
    const rows = eligible(db, id, p);
    if (!rows.length) return null;
    if (source) return rows.find(r => r.source === source && r.kind === 'range') || null;
    if (['RAPTT', 'APTT_DELTA', 'TT_DELTA'].includes(id) && rows.some(r => r.kind === 'threshold')) {
      return rows.find(r => r.kind === 'threshold');
    }
    return rows.find(r => r.auto) || null;
  }

  function grade(r, value, unit) {
    if (r?.kind === 'threshold' && ['TT_DELTA', 'APTT_DELTA'].includes(r.id) && unit === 's' && Number.isFinite(value)) {
      return value > Number(r.value.slice(1)) ? 'H' : 'UNKNOWN';
    }
    if (!r || value == null || value === '' || !Number.isFinite(value) || value < 0 || r.unit !== unit) return 'UNKNOWN';
    if (r.kind === 'threshold' && r.value === '>1.2' && r.id === 'RAPTT') return value > 1.2 ? 'H' : 'UNKNOWN';
    if (r.kind !== 'range' || (r.low == null && r.high == null)) return 'UNKNOWN';
    if (r.low != null && (value < r.low || (r.open && value === r.low))) return 'L';
    if (r.high != null && (value > r.high || (r.open && value === r.high))) return 'H';
    return 'N';
  }

  function makeContext(db, mode, patient, ids, sources = {}) {
    if (!Object.prototype.hasOwnProperty.call(db.ai, mode)) throw Error('Unknown mode');
    const tests = [...new Set(ids)].map(id => {
      const t = db.tests[id];
      if (!t || !Object.prototype.hasOwnProperty.call(db.tests, id)) throw Error('Unknown test: ' + id);
      const r = resolve(db, id, patient, sources[id]);
      return {
        id,
        name: t.name,
        reference: r,
        source: r ? db.sources[r.source] : null,
        other: r ? [] : eligible(db, id, patient).filter(x => ['category', 'qualitative', 'template'].includes(x.kind)),
        hint: db.context[t.panel]
      };
    });
    return { version: db.version, instructions: db.ai[mode], missing: db.policy.missing, tests };
  }

  // ══════════════════════════════════════════════════════════════════
  // 2. DISPLAY & FORMATTING HELPERS (parity with medsimproM_TraCuu.html)
  // ══════════════════════════════════════════════════════════════════
  function normalizeText(str) {
    return String(str ?? '')
      .toLowerCase()
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .replace(/đ/g, 'd')
      .replace(/[^a-z0-9]/g, '');
  }

  function stripDiacriticsKeepSpaces(str) {
    return String(str ?? '')
      .toLowerCase()
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .replace(/đ/g, 'd')
      .replace(/\s+/g, ' ')
      .trim();
  }

  function formatValue(r) {
    if (!r) return '—';
    if (r.kind === 'percentiles' && r.value) return 'P5–P95 ' + r.value.p5 + '–' + r.value.p95;
    if (r.value != null) return Array.isArray(r.value) ? r.value.join(' / ') : String(r.value);
    if (r.low == null && r.high == null) return '—';
    if (r.low == null) return (r.open ? '<' : '≤') + r.high;
    if (r.high == null) return (r.open ? '>' : '≥') + r.low;
    return r.low === r.high ? String(r.low) : r.low + '–' + r.high;
  }

  function formatAge(ageStr) {
    if (!ageStr) return '—';
    return String(ageStr)
      .replaceAll('y', ' tuổi')
      .replaceAll('m', ' tháng')
      .replaceAll('d', ' ngày')
      .replace(/:$/, ' trở lên')
      .replace(':', ' đến dưới ');
  }

  function formatSex(sex) {
    return ({ M: 'Nam', F: 'Nữ', '*': 'Chung' })[sex] || 'Chung';
  }

  function getRecordTag(r) {
    if (!r) return { label: 'Chưa có mốc', tone: 'neutral' };
    if (r.auto) return { label: 'Khoảng tham chiếu', tone: 'ok' };
    const map = {
      threshold:   { label: 'Ngưỡng kéo dài', tone: 'warn' },
      qualitative: { label: 'Định tính',      tone: 'info' },
      template:    { label: 'Mẫu mô tả',      tone: 'info' },
      study:       { label: 'Đối chiếu',      tone: 'muted' },
      point:       { label: 'Mốc đơn',        tone: 'muted' },
      conflict:    { label: 'Cần xác minh',   tone: 'danger' },
      lecture:     { label: 'Mốc slide',      tone: 'info' },
      category:    { label: 'Phân loại',      tone: 'info' },
      percentiles: { label: 'Phân vị',        tone: 'muted' }
    };
    return map[r.kind] || { label: 'Cần chọn labo', tone: 'warn' };
  }

  // ══════════════════════════════════════════════════════════════════
  // 3. PATIENT PROFILE PARSER (deterministic synthetic ISO dates)
  // ══════════════════════════════════════════════════════════════════
  const ANCHOR_AT = '2026-01-01';

  function subtractFromAnchor(amount, unit) {
    const atDate = new Date(ANCHOR_AT + 'T00:00:00Z');
    const n = Math.max(0, Math.floor(amount));
    if (unit === 'd') {
      const d = new Date(+atDate - n * 86400000);
      return d.toISOString().slice(0, 10);
    }
    if (unit === 'w') {
      const d = new Date(+atDate - n * 7 * 86400000);
      return d.toISOString().slice(0, 10);
    }
    let y = atDate.getUTCFullYear();
    let m = atDate.getUTCMonth();
    const day = atDate.getUTCDate();
    if (unit === 'y') {
      y -= n;
    } else if (unit === 'm') {
      const total = y * 12 + m - n;
      y = Math.floor(total / 12);
      m = ((total % 12) + 12) % 12;
    }
    const maxDay = new Date(Date.UTC(y, m + 1, 0)).getUTCDate();
    return new Date(Date.UTC(y, m, Math.min(day, maxDay))).toISOString().slice(0, 10);
  }

  function parseAgeString(raw) {
    if (raw == null || raw === '') return null;
    if (typeof raw === 'number' && Number.isFinite(raw) && raw >= 0) {
      return { amount: raw, unit: 'y', label: `${raw} tuổi` };
    }
    const s = stripDiacriticsKeepSpaces(raw);
    if (!s) return null;

    if (/\bso sinh\b|\bnewborn\b|\bneonat/.test(s)) {
      return { amount: 2, unit: 'd', label: 'sơ sinh (2 ngày)' };
    }
    let m;
    if ((m = s.match(/(\d{1,3})\s*(?:ngay tuoi|ngay|ng\b|days?|d\b)/))) {
      const v = Number(m[1]);
      if (v >= 0 && v <= 400) return { amount: v, unit: 'd', label: `${v} ngày` };
    }
    if ((m = s.match(/(\d{1,3})\s*(?:tuan tuoi|tuan|weeks?|wks?|w\b)/))) {
      const v = Number(m[1]);
      if (v >= 0 && v <= 200) return { amount: v, unit: 'w', label: `${v} tuần` };
    }
    if ((m = s.match(/(\d{1,3})\s*(?:thang tuoi|thang|th\b|months?|mos?|m\b)/))) {
      const v = Number(m[1]);
      if (v >= 0 && v <= 240) return { amount: v, unit: 'm', label: `${v} tháng` };
    }
    if ((m = s.match(/(\d{1,3})\s*(?:tuoi|nam tuoi|years?\s*old|y\/o|yo\b|yr\b|yrs?\b|y\b|\bt\b)/))) {
      const v = Number(m[1]);
      if (v >= 0 && v <= 125) return { amount: v, unit: 'y', label: `${v} tuổi` };
    }
    // Pure integer in dedicated age field
    if (/^\d{1,3}$/.test(s)) {
      const v = Number(s);
      if (v >= 0 && v <= 125) return { amount: v, unit: 'y', label: `${v} tuổi` };
    }
    return null;
  }

  function parseSexString(raw, isDedicatedField = false) {
    if (raw == null || raw === '') return '*';
    const s = stripDiacriticsKeepSpaces(raw);
    if (!s) return '*';
    if (isDedicatedField) {
      if (s === 'm' || s === 'nam' || s === 'male' || s.startsWith('nam')) return 'M';
      if (s === 'f' || s === 'nu' || s === 'female' || s.startsWith('nu')) return 'F';
      return '*';
    }
    const maleHit = /\b(be trai|benh nhan nam|bn nam|nam gioi|nam|dan ong|trai|anh|ong|chu|bac trai|male)\b/.test(s);
    const femaleHit = /\b(be gai|benh nhan nu|bn nu|nu gioi|nu sinh|nu|phu nu|thai phu|san phu|chi|ba|co|gai|female)\b/.test(s);
    if (maleHit && !femaleHit) return 'M';
    if (femaleHit && !maleHit) return 'F';
    // Fallback check when paired with age like "M 25" or "25F"
    if (/\b\d+\s*f\b|\bf\s*\d+\b/.test(s)) return 'F';
    if (/\b\d+\s*m\b|\bm\s*\d+\b/.test(s)) return 'M';
    return '*';
  }

  function parsePatientProfile(input = {}) {
    const combinedText = [input.text, input.extra].filter(Boolean).join(' ');
    const normCombined = stripDiacriticsKeepSpaces(combinedText);

    const pregnant = Boolean(input.pregnant) || /\b(mang thai|thai ky|co thai|thai phu|san phu|bau|pregnant|pregnancy)\b/.test(normCombined);
    const preterm = Boolean(input.preterm) || /\b(sinh non|de non|non thang|preterm|premature)\b/.test(normCombined);

    let ageParsed = parseAgeString(input.age);
    if (!ageParsed && combinedText) {
      ageParsed = parseAgeString(combinedText);
    }
    const ageSpecified = Boolean(ageParsed);
    const effectiveAge = ageParsed || { amount: 25, unit: 'y', label: 'người lớn mặc định (25 tuổi)' };

    let sex = parseSexString(input.sex, true);
    if (sex === '*' && combinedText) {
      sex = parseSexString(combinedText, false);
    }
    if (sex === '*' && pregnant) sex = 'F';
    const sexSpecified = sex !== '*';

    const birth = subtractFromAnchor(effectiveAge.amount, effectiveAge.unit);
    return {
      birth,
      at: ANCHOR_AT,
      sex,
      pregnant,
      preterm,
      ageSpecified,
      sexSpecified,
      ageLabel: effectiveAge.label
    };
  }

  // ══════════════════════════════════════════════════════════════════
  // 4. FALSE-POSITIVE-SAFE TEST & PANEL DETECTOR
  // ══════════════════════════════════════════════════════════════════
  const SHORT_SAFE_IDS = new Set([
    'K', 'NA', 'CL', 'CA', 'MG', 'FE', 'UA', 'TP', 'PC', 'PS', 'AT',
    'PT', 'TT', 'BT', 'CT', 'TF', 'IG', 'FV', 'FX', 'TG'
  ]);

  const PANEL_KEYWORDS = [
    { re: /\b(cong thuc mau|ctm|cbc|huyet do|tong phan tich te bao mau|tpttb|tpb|te bao mau ngoai vi)\b/, ids: ['RBC', 'HGB', 'HCT', 'MCV', 'MCH', 'MCHC', 'RDW_CV', 'PLT', 'MPV', 'WBC', 'NEU_PCT', 'NEU_ABS', 'LYM_PCT', 'LYM_ABS', 'MONO_PCT', 'MONO_ABS', 'EOS_PCT', 'EOS_ABS', 'BASO_PCT', 'BASO_ABS'] },
    { re: /\b(hong cau luoi|reticulocyte|ret\s*%|ret\s*#)\b/, ids: ['RET_PCT', 'RET_ABS', 'IRF', 'RET_HE'] },
    { re: /\b(tieu ban mau|phe[dt] mau|hinh thai hong cau|hinh thai bach cau|hinh thai tieu cau|blood smear)\b/, ids: ['SM_RBC', 'SM_WBC', 'SM_PLT'] },
    { re: /\b(dong mau co ban|dong cam mau|coag|coagulation|rl dong mau|roi loan dong mau)\b/, ids: ['PT', 'PT_PCT', 'INR', 'APTT', 'RAPTT', 'TT', 'FIB', 'DD_FEU', 'DD_DDU'] },
    { re: /\b(yeu to dong mau|hemophilia|benh ua chay mau|von willebrand|vwf)\b/, ids: ['FVIII', 'FIX', 'FXI', 'FXII', 'VWF_AG', 'VWF_CBA', 'APTT', 'PT', 'FIB'] },
    { re: /\b(chuyen hoa sat|bilan sat|bo sat|iron profile|iron panel|thieu sat|du tru sat)\b/, ids: ['FE', 'TIBC', 'TSAT', 'TF', 'FERR', 'STFR'] },
    { re: /\b(dien di hemoglobin|dien di hb|phan tich hemoglobin|thalassemia|hb electrophoresis)\b/, ids: ['HBA', 'HBA2', 'HBF', 'HB_VAR'] },
    { re: /\b(tan mau|huyet tan|hemolysis|hemolytic|suc ben hong cau)\b/, ids: ['LDH', 'HAPT', 'TBIL', 'DBIL', 'IBIL', 'G6PD', 'RET_PCT', 'RET_ABS', 'DAT', 'OSM_START', 'OSM_END'] },
    { re: /\b(coombs|khang globulin|\bdat\b|\biat\b)\b/, ids: ['DAT', 'IAT'] },
    { re: /\b(tuy do|tuy xuong|chọc tuy|choc tuy|bone marrow)\b/, ids: ['BM_TNC_ABS', 'BM_CD34_ABS', 'BM_ERY_PCT', 'BM_GRAN_ABS', 'BM_MYBL_PCT', 'BM_SEG_PCT', 'BM_LYM_PCT', 'BM_ME'] },
    { re: /\b(nhom mau|he abo|\babo\b|\brhd\b|rh\s*\(|rh\s*am|rh\s*duong)\b/, ids: ['ABO', 'RHD'] },
    { re: /\b(dien giai do|dien giai|electrolytes?)\b/, ids: ['NA', 'K', 'CL', 'HCO3', 'CA', 'MG', 'PHOS'] },
    { re: /\b(chuc nang gan|men gan|liver function|lft)\b/, ids: ['AST', 'ALT', 'ALP', 'GGT', 'TBIL', 'DBIL', 'ALB', 'TP'] },
    { re: /\b(chuc nang than|renal function|rft)\b/, ids: ['UREA', 'BUN', 'CREA', 'UA'] },
    { re: /\b(sinh hoa mau|sinh hoa|biochemistry)\b/, ids: ['NA', 'K', 'CL', 'CA', 'UREA', 'CREA', 'GLU_F', 'AST', 'ALT', 'TBIL', 'DBIL', 'ALB', 'CRP'] },
    { re: /\b(sieu am bung|kich thuoc lach|lach to|kich thuoc gan|gan to|tinh mach cua)\b/, ids: ['US_SP', 'US_SW', 'US_ST', 'US_LIVER', 'US_PV', 'US_VMAX', 'US_NODES', 'US_FLUID'] },
    { re: /\b(mau lang|toc do lang mau|\besr\b|\bvs\b)\b/, ids: ['ESR1', 'ESR2'] }
  ];

  const ALIAS_RULES = [
    // CBC & RBC
    { re: /\b(huyet sac to|hemoglobin|\bhgb\b|\bhb\b(?!\s*a|\s*f|\s*s|\s*1c))/, ids: ['HGB'] },
    { re: /\b(hong cau|rbc|erythrocyte)\b(?!\s*luoi|\s*co nhan)/, ids: ['RBC'] },
    { re: /\b(hematocrit|dung tich hong cau|\bhct\b)\b/, ids: ['HCT'] },
    { re: /\b(the tich trung binh hong cau|\bmcv\b)\b/, ids: ['MCV'] },
    { re: /\b(luong hb trung binh|\bmch\b)\b/, ids: ['MCH'] },
    { re: /\b(nong do hb trung binh|\bmchc\b)\b/, ids: ['MCHC'] },
    { re: /\brdw[\s_-]*cv\b/, ids: ['RDW_CV'] },
    { re: /\brdw[\s_-]*sd\b/, ids: ['RDW_SD'] },
    { re: /\b(rdw|do phan bo kich thuoc hong cau)\b/, ids: ['RDW_CV', 'RDW_SD'] },
    { re: /\b(tieu cau|\bplt\b|platelet)\b(?!\s*lon|\s*non)/, ids: ['PLT'] },
    { re: /\b(mpv|the tich trung binh tieu cau)\b/, ids: ['MPV'] },
    { re: /\b(pdw|do phan bo kich thuoc tieu cau)\b/, ids: ['PDW'] },
    { re: /\bp[\s_-]*lcr\b|ty le tieu cau lon/, ids: ['P_LCR'] },
    { re: /\b(plateletcrit|the tich khoi tieu cau)\b/, ids: ['PCT'] },
    { re: /\b(ipf|ty le tieu cau non)\b/, ids: ['IPF'] },
    { re: /\b(tong bach cau|bach cau|\bwbc\b|leukocyte)\b(?!\s*hat|\s*trung tinh|\s*lympho|\s*mono|\s*ua)/, ids: ['WBC'] },
    { re: /\b(nrbc|hong cau co nhan)\b/, ids: ['NRBC'] },
    { re: /\b(trung tinh dua|bach cau dua|band neutrophil)\b/, ids: ['BAND'] },
    { re: /\b(neutrophil|trung tinh|\bneu\b|\banc\b)\b/, ids: ['NEU_PCT', 'NEU_ABS'] },
    { re: /\b(lympho|lymphocyte|\blym\b)\b/, ids: ['LYM_PCT', 'LYM_ABS'] },
    { re: /\b(monocyte|\bmono\b)\b/, ids: ['MONO_PCT', 'MONO_ABS'] },
    { re: /\b(ua acid|bach cau ai toan|eosinophil|\beos\b)\b/, ids: ['EOS_PCT', 'EOS_ABS'] },
    { re: /\b(ua base|bach cau ai kiem|basophil|\bbaso\b)\b/, ids: ['BASO_PCT', 'BASO_ABS'] },
    { re: /\b(bach cau hat non|immature granulocyte|\big[\s_-]*pct\b|\big[\s_-]*abs\b)\b/, ids: ['IG_PCT', 'IG_ABS'] },
    { re: /\b(cd4\s*\/\s*cd8|cd4[\s_-]*8)\b/, ids: ['CD4_8'] },
    { re: /\b(cd4)\b/, ids: ['CD4_PCT', 'CD4_ABS'] },

    // Reticulocyte
    { re: /\bret[\s_-]*he\b|hb hong cau luoi/, ids: ['RET_HE'] },
    { re: /\b(irf|hong cau luoi non)\b/, ids: ['IRF'] },
    { re: /\bret[\s_-]*pct\b|ty le hong cau luoi/, ids: ['RET_PCT'] },
    { re: /\bret[\s_-]*abs\b|so luong hong cau luoi/, ids: ['RET_ABS'] },

    // Coagulation
    { re: /\b(prothrombin|\bpt[\s_-]*pct\b|ty le prothrombin|quick)\b/, ids: ['PT', 'PT_PCT'] },
    { re: /\binr\b/, ids: ['INR'] },
    { re: /\b(r[\s_-]*aptt|raptt|aptt benh\s*\/\s*chung|aptt ratio)\b/, ids: ['RAPTT'] },
    { re: /\baptt[\s_-]*delta\b|aptt tru chung/, ids: ['APTT_DELTA'] },
    { re: /\b(aptt|activated partial thromboplastin|tck)\b/, ids: ['APTT'] },
    { re: /\b(r[\s_-]*tt|rtt|tt benh\s*\/\s*chung)\b/, ids: ['RTT'] },
    { re: /\btt[\s_-]*delta\b|tt tru chung/, ids: ['TT_DELTA'] },
    { re: /\b(thrombin time|thoi gian thrombin)\b/, ids: ['TT'] },
    { re: /\b(fibrinogen|\bfib\b)\b/, ids: ['FIB'] },
    { re: /\b(d[\s_-]*dimer|ddimer)\b/, ids: ['DD_FEU', 'DD_DDU'] },
    { re: /\b(mau chay|bleeding time|ts\b)\b/, ids: ['BT'] },
    { re: /\b(mau dong|clotting time|tc\b)\b/, ids: ['CT'] },
    { re: /\bhowell\b/, ids: ['HOWELL'] },
    { re: /\b(eclt|euglobulin)\b/, ids: ['ECLT'] },
    { re: /\breptilase\b/, ids: ['REPT'] },

    // Factors & Inhibitors
    { re: /\b(vwf[\s_-]*ag|khang nguyen vwf)\b/, ids: ['VWF_AG'] },
    { re: /\b(vwf[\s_-]*cba|gan collagen vwf)\b/, ids: ['VWF_CBA'] },
    { re: /\b(protein\s*c)\b/, ids: ['PC'] },
    { re: /\b(protein\s*s\s*tu\s*do|ps[\s_-]*free)\b/, ids: ['PS_FREE'] },
    { re: /\b(protein\s*s)\b/, ids: ['PS_FREE', 'PS_TOTAL'] },
    { re: /\b(antithrombin|at[\s_-]*iii)\b/, ids: ['AT'] },
    { re: /\b(bethesda|chat uc che)\b/, ids: ['INHIB'] },
    { re: /\b(yeu to\s*(?:2|ii)\b|\bfii\b)/, ids: ['FII'] },
    { re: /\b(yeu to\s*(?:5|v)\b)/, ids: ['FV'] },
    { re: /\b(yeu to\s*(?:7|vii)\b|\bfvii\b)/, ids: ['FVII'] },
    { re: /\b(yeu to\s*(?:8|viii)\b|\bfviii\b)/, ids: ['FVIII', 'FVIII_CHR'] },
    { re: /\b(yeu to\s*(?:9|ix)\b|\bfix\b)/, ids: ['FIX'] },
    { re: /\b(yeu to\s*(?:10|x)\b)/, ids: ['FX'] },
    { re: /\b(yeu to\s*(?:11|xi)\b|\bfxi\b)/, ids: ['FXI'] },
    { re: /\b(yeu to\s*(?:12|xii)\b|\bfxii\b)/, ids: ['FXII'] },
    { re: /\b(yeu to\s*(?:13|xiii)\b|\bfxiii\b)/, ids: ['FXIII'] },

    // Iron
    { re: /\b(sat huyet thanh|serum iron|sat\s*huyet)\b/, ids: ['FE'] },
    { re: /\b(tibc|kha nang gan sat)\b/, ids: ['TIBC'] },
    { re: /\b(tsat|do bao hoa transferrin|bao hoa transferrin)\b/, ids: ['TSAT'] },
    { re: /\b(transferrin)\b/, ids: ['TF'] },
    { re: /\b(ferritin|\bferr\b)\b/, ids: ['FERR'] },
    { re: /\b(stfr|thu the transferrin hoa tan)\b/, ids: ['STFR'] },

    // Hemoglobin
    { re: /\bhb\s*a2\b|hba2/, ids: ['HBA2'] },
    { re: /\bhb\s*f\b|hbf/, ids: ['HBF'] },
    { re: /\bhb\s*a\b(?!\s*1c|2)|hba(?!2|1c)/, ids: ['HBA'] },
    { re: /\b(bien the hb|hb[\s_-]*var|hbe|hbs|hbh)\b/, ids: ['HB_VAR'] },

    // Hemolysis
    { re: /\b(ldh|lactate dehydrogenase)\b/, ids: ['LDH'] },
    { re: /\b(haptoglobin|\bhapt\b)\b/, ids: ['HAPT'] },
    { re: /\b(g6pd)\b/, ids: ['G6PD'] },
    { re: /\b(bilirubin toan phan|tbil|bili tp)\b/, ids: ['TBIL'] },
    { re: /\b(bilirubin truc tiep|dbil|bili tt)\b/, ids: ['DBIL'] },
    { re: /\b(bilirubin gian tiep|ibil|bili gt)\b/, ids: ['IBIL'] },
    { re: /\b(bilirubin|\bbili\b)\b/, ids: ['TBIL', 'DBIL', 'IBIL'] },
    { re: /\b(hb nieu|hemoglobin nieu|u[\s_-]*hb)\b/, ids: ['U_HB'] },
    { re: /\b(suc ben hong cau|osmotic fragility|osm[\s_-]*start|osm[\s_-]*end)\b/, ids: ['OSM_START', 'OSM_END', 'FRAG_50'] },
    { re: /\b(stercobilinogen)\b/, ids: ['STERC'] },
    { re: /\b(ngung ket lanh|cold agglutinin)\b/, ids: ['COLD'] },

    // Chemistry (full names only for short codes!)
    { re: /\b(natri|sodium)\b/, ids: ['NA'] },
    { re: /\b(kali|potassium)\b/, ids: ['K'] },
    { re: /\b(clorua|chloride|clo huyet thanh)\b/, ids: ['CL'] },
    { re: /\b(bicarbonat|bicarbonate|hco3)\b/, ids: ['HCO3'] },
    { re: /\b(calci|canxi|calcium)\b/, ids: ['CA'] },
    { re: /\b(magnesi|magie|magnesium)\b/, ids: ['MG'] },
    { re: /\b(phosphat|photpho|phosphate|phos)\b/, ids: ['PHOS'] },
    { re: /\b(ure|urea)\b(?!\s*nieu)/, ids: ['UREA'] },
    { re: /\b(bun|nito ure)\b/, ids: ['BUN'] },
    { re: /\b(creatinin|creatinine|\bcrea\b)\b/, ids: ['CREA'] },
    { re: /\b(acid uric|axit uric|uric acid)\b/, ids: ['UA'] },
    { re: /\b(glucose doi|duong huyet doi|glu[\s_-]*f)\b/, ids: ['GLU_F'] },
    { re: /\b(glucose ngau nhien|glu[\s_-]*r)\b/, ids: ['GLU_R'] },
    { re: /\b(glucose|duong huyet|duong mau)\b/, ids: ['GLU_F', 'GLU_R'] },
    { re: /\b(ast|sgot|\bgot\b)\b/, ids: ['AST'] },
    { re: /\b(alt|sgpt|\bgpt\b)\b/, ids: ['ALT'] },
    { re: /\b(alp|phosphatase kiem)\b/, ids: ['ALP'] },
    { re: /\b(ggt|gamma gt)\b/, ids: ['GGT'] },
    { re: /\b(protein toan phan|protid toan phan)\b/, ids: ['TP'] },
    { re: /\b(albumin|\balb\b)\b/, ids: ['ALB'] },
    { re: /\b(globulin|\bglob\b)\b/, ids: ['GLOB'] },
    { re: /\b(crp|protein c phan ung)\b/, ids: ['CRP'] },
    { re: /\b(vitamin\s*b12|vit\s*b12|cobalamin|\bb12\b)\b/, ids: ['B12'] },
    { re: /\b(folate|folic|acid folic|\bfol\b)\b/, ids: ['FOL'] },
    { re: /\b(amylase|\bamy\b)\b/, ids: ['AMY'] },
    { re: /\b(cholesterol|\bchol\b)\b/, ids: ['CHOL'] },
    { re: /\b(triglycerid|triglyceride)\b/, ids: ['TG'] },
    { re: /\b(esr|mau lang)\b/, ids: ['ESR1', 'ESR2'] }
  ];

  // Uppercase lab notation guards for short 1–2 letter IDs & ion notation
  const SHORT_NOTATION_PATTERNS = [
    { re: /\bNa\s*[+⁺]/, id: 'NA' },
    { re: /\bK\s*[+⁺]/, id: 'K' },
    { re: /\bCl\s*[-−]/, id: 'CL' },
    { re: /\bCa\s*(?:2\+|²⁺|\+\+)/, id: 'CA' },
    { re: /\bMg\s*(?:2\+|²⁺|\+\+)/, id: 'MG' },
    { re: /\b(NA|CL|CA|MG|FE|UA|TP|PC|PS|AT|PT|TT|BT|CT|TF|IG|FV|FX|TG)\s*(?:[:=<>≤≥]|\d|\([^)]*(?:%|s|g|mg|mmol|µmol|umol|U\/L|G\/L|T\/L)|[+-]?\d+(?:[.,]\d+)?\s*(?:mmol|µmol|umol|mg|g\/|%|s|sec|giay|U\/L|IU|BU))/, captureId: true },
    { re: /\bK\s*(?:[:=<>≤≥]\s*\d|\d+(?:[.,]\d+)?\s*(?:mmol|mEq))/, id: 'K' },
    { re: /\b(?:Na|Cl|Ca|Mg|Fe)\s*(?:[:=<>≤≥]\s*\d+(?:[.,]\d+)?|\d+(?:[.,]\d+)?\s*(?:mmol|µmol|umol|mEq|mg\/|µg\/|ug\/))/, mapUpper: true }
  ];

  function detectTestIds(db, text, opts = {}) {
    if (!db || !db.tests || !text) return [];
    const maxIds = Number.isFinite(opts.maxIds) ? opts.maxIds : 28;
    const raw = String(text);
    const norm = stripDiacriticsKeepSpaces(raw);
    if (!norm) return [];

    const found = [];
    const seen = new Set();
    const addId = id => {
      if (id && Object.prototype.hasOwnProperty.call(db.tests, id) && !seen.has(id)) {
        seen.add(id);
        found.push(id);
      }
    };

    // 1. Explicit uppercase ion / lab notation for short codes
    for (const pat of SHORT_NOTATION_PATTERNS) {
      const rx = new RegExp(pat.re.source, 'g');
      let m;
      while ((m = rx.exec(raw)) !== null) {
        if (pat.id) {
          addId(pat.id);
        } else if (pat.captureId && m[1]) {
          addId(m[1].toUpperCase());
        } else if (pat.mapUpper) {
          const tok = m[0].match(/^[A-Za-z]+/);
          if (tok) addId(tok[0].toUpperCase());
        }
      }
    }

    // 2. Alias rules (Vietnamese & English clinical names)
    for (const rule of ALIAS_RULES) {
      if (rule.re.test(norm)) {
        rule.ids.forEach(addId);
      }
    }

    // 3. Exact IDs >= 3 chars (case-insensitive word boundary, skipping short ambiguous IDs)
    for (const id of Object.keys(db.tests)) {
      if (SHORT_SAFE_IDS.has(id) || id.length < 3) continue;
      const escaped = id.replace(/_/g, '[\\s_-]*');
      const rx = new RegExp('(?:^|[^a-z0-9])' + escaped + '(?:$|[^a-z0-9])', 'i');
      if (rx.test(norm)) addId(id);
    }

    // 4. Normalized test names (length >= 5) — skip ambiguous short names like "lách", "gan", "mono"
    for (const [id, meta] of Object.entries(db.tests)) {
      if (seen.has(id)) continue;
      const nameNorm = stripDiacriticsKeepSpaces(meta.name);
      if (nameNorm.length >= 6 && !/^(gan|hach|than|tuy|mono|lympho|trung tinh|hồng cầu)/.test(nameNorm)) {
        if (norm.includes(nameNorm)) addId(id);
      }
    }

    // 5. Panel keywords (added after specific tests so specific hits stay first within maxIds)
    for (const pk of PANEL_KEYWORDS) {
      if (pk.re.test(norm)) {
        pk.ids.forEach(addId);
      }
    }

    return found.slice(0, maxIds);
  }

  // ══════════════════════════════════════════════════════════════════
  // 5. REFERENCE-RANGE INTENT DETECTOR
  // ══════════════════════════════════════════════════════════════════
  const REF_KEYWORD_RE = /\b(khoang tham chieu|tham chieu|chi so binh thuong|binh thuong la|binh thuong bao nhieu|gia tri binh thuong|gia tri chuan|chi so chuan|nguong|moc tham chieu|don vi chuan|cao hay thap|co cao khong|co thap khong|co giam khong|co tang khong|tang hay giam|bat thuong khong|reference range|normal range|lab value|bang tong hop|s2\.3|s23|medsimprom)\b/;
  const QUERY_CUE_RE = /\b(bao nhieu|la gi|la sao|doc ket qua|doc giup|giai thich|danh gia|kiem tra|chi so|ket qua|co binh thuong|co on khong|co sao khong|vuot nguong|duoi nguong)\b/;
  const LAB_UNIT_RE = /(?:g\/l|g\/dl|t\/l|g\/l|10\^9|10\^12|10\^3|\/ul|\/µl|fl|pg|mmol\/l|µmol\/l|umol\/l|µg\/l|ug\/l|µg\/dl|mg\/l|mg\/dl|ng\/ml|ng\/l|u\/l|iu\/dl|u\/dl|u\/ghb|feu|ddu|bu\/ml|ratio|cm\/s|mm\/h)/i;

  function isReferenceRangeQuery(text, detectedIds = []) {
    const raw = String(text ?? '');
    const norm = stripDiacriticsKeepSpaces(raw);
    if (!norm) return false;
    if (REF_KEYWORD_RE.test(norm)) return true;
    if (Array.isArray(detectedIds) && detectedIds.length > 0) {
      if (QUERY_CUE_RE.test(norm)) return true;
      if (LAB_UNIT_RE.test(raw)) return true;
      if (/\d+(?:[.,]\d+)?/.test(raw)) return true;
    }
    return false;
  }

  // ══════════════════════════════════════════════════════════════════
  // 6. SAFE UNIT NORMALIZATION & DETERMINISTIC GRADING
  // ══════════════════════════════════════════════════════════════════
  function cleanUnitToken(u) {
    return String(u ?? '')
      .trim()
      .toLowerCase()
      .replace(/μ/g, 'µ')
      .replace(/umol/g, 'µmol')
      .replace(/ug/g, 'µg')
      .replace(/ul\b/g, 'µl')
      .replace(/\s+/g, '')
      .replace(/gam\/100ml/g, 'g/dl')
      .replace(/gr\/l/g, 'g/l')
      .replace(/10\^3\/µl|k\/µl|x10\^9\/l|\*10\^9\/l|10e9\/l|10⁹\/l/g, 'g/l')
      .replace(/10\^6\/µl|m\/µl|x10\^12\/l|\*10\^12\/l|10e12\/l|10¹²\/l/g, 't/l');
  }

  function normalizeUnitForRecord(record, value, rawUnit) {
    if (!record || !Number.isFinite(value)) {
      return { value, unit: rawUnit || '', converted: false };
    }
    const target = cleanUnitToken(record.unit);
    const src = cleanUnitToken(rawUnit);

    if (!src) {
      return { value, unit: record.unit, converted: false };
    }
    if (src === target) {
      return { value, unit: record.unit, converted: false };
    }

    // Preserve D-dimer FEU vs DDU separation (NEVER convert!)
    if ((record.id === 'DD_FEU' || record.id === 'DD_DDU') && src !== target) {
      return { value, unit: rawUnit, converted: false };
    }
    // Hb/MCHC: g/dL -> g/L (x10)
    if (target === 'g/l' && src === 'g/dl' && ['HGB', 'MCHC'].includes(record.id)) {
      return { value: Math.round(value * 10000) / 1000, unit: 'g/L', converted: true };
    }
    if (target === 'g/dl' && src === 'g/l' && ['HGB', 'MCHC'].includes(record.id)) {
      return { value: Math.round(value * 100) / 1000, unit: 'g/dL', converted: true };
    }
    // HCT: % -> L/L (/100)
    if (record.id === 'HCT' && target === 'l/l' && src === '%') {
      return { value: Math.round(value * 100) / 10000, unit: 'L/L', converted: true };
    }
    if (record.id === 'HCT' && target === '%' && src === 'l/l') {
      return { value: Math.round(value * 10000) / 100, unit: '%', converted: true };
    }
    // Ferritin: ng/mL == µg/L
    if (record.id === 'FERR' && target === 'µg/l' && src === 'ng/ml') {
      return { value, unit: 'µg/L', converted: true };
    }
    // Iron: 1 µmol/L = 5.5845 µg/dL
    if (record.id === 'FE' && target === 'µmol/l' && src === 'µg/dl') {
      return { value: Math.round((value / 5.5845) * 100) / 100, unit: 'µmol/L', converted: true };
    }
    // Bilirubin: 1 mg/dL = 17.1 µmol/L
    if (['TBIL', 'DBIL', 'IBIL'].includes(record.id) && target === 'µmol/l' && src === 'mg/dl') {
      return { value: Math.round(value * 17.1 * 100) / 100, unit: 'µmol/L', converted: true };
    }
    // Creatinine: 1 mg/dL = 88.4 µmol/L
    if (record.id === 'CREA' && target === 'µmol/l' && src === 'mg/dl') {
      return { value: Math.round(value * 88.4 * 10) / 10, unit: 'µmol/L', converted: true };
    }
    // WBC/PLT/ABS equivalence: 10^9/L, 10^3/µL, K/µL -> G/L already handled by cleanUnitToken
    if (target === 'g/l' && src === 'g/l') return { value, unit: 'G/L', converted: true };
    if (target === 't/l' && src === 't/l') return { value, unit: 'T/L', converted: true };
    // B12: pg/mL == ng/L
    if (record.id === 'B12' && target === 'ng/l' && src === 'pg/ml') {
      return { value, unit: 'ng/L', converted: true };
    }
    // Folate: ng/mL == µg/L
    if (record.id === 'FOL' && target === 'µg/l' && src === 'ng/ml') {
      return { value, unit: 'µg/L', converted: true };
    }
    // Albumin/TP/Globulin: g/dL -> g/L
    if (['TP', 'ALB', 'GLOB'].includes(record.id) && target === 'g/l' && src === 'g/dl') {
      return { value: Math.round(value * 100) / 10, unit: 'g/L', converted: true };
    }
    // Seconds alias
    if (target === 's' && (src === 'sec' || src === 'giay')) {
      return { value, unit: 's', converted: true };
    }

    return { value, unit: rawUnit, converted: false };
  }

  function parseNumeric(str) {
    if (typeof str === 'number') return Number.isFinite(str) ? str : NaN;
    const m = String(str ?? '').trim().replace(',', '.').match(/^-?\d+(?:\.\d+)?/);
    return m ? Number(m[0]) : NaN;
  }

  // Extract explicit `TEST_CODE + number (+ optional unit)` mentions from free text
  function evaluateMentionedValues(db, text, patient, ids = []) {
    if (!db || !text) return [];
    const candidateIds = ids.length ? ids : detectTestIds(db, text);
    if (!candidateIds.length) return [];

    const results = [];
    const seen = new Set();
    const raw = String(text);

    for (const id of candidateIds) {
      if (seen.has(id)) continue;
      const meta = db.tests[id];
      if (!meta) continue;
      const ref = resolve(db, id, patient);
      if (!ref) continue;

      const labelPatterns = [id.replace(/_/g, '[\\s_-]*')];
      if (id === 'HGB') labelPatterns.push('Hb');
      if (id === 'RAPTT') labelPatterns.push('rAPTT', 'r-APTT');
      if (id === 'RTT') labelPatterns.push('rTT', 'r-TT');
      if (id === 'FERR') labelPatterns.push('ferritin');
      if (id === 'FIB') labelPatterns.push('fibrinogen');
      if (id === 'DD_FEU') labelPatterns.push('D-dimer', 'D\\s*dimer');
      if (id === 'TBIL') labelPatterns.push('bilirubin\\s*tp', 'bilirubin\\s*to[àa]n\\s*ph[ầa]n');
      if (id === 'DBIL') labelPatterns.push('bilirubin\\s*tt', 'bilirubin\\s*tr[ựự]c\\s*ti[ếế]p');
      if (id === 'IBIL') labelPatterns.push('bilirubin\\s*gt', 'bilirubin\\s*gi[áá]n\\s*ti[ếế]p');
      if (id === 'CREA') labelPatterns.push('creatinin');
      if (id === 'NEU_ABS') labelPatterns.push('ANC');

      const rx = new RegExp(
        '(?:^|[^A-Za-z0-9_])(' + labelPatterns.join('|') + ')\\s*(?:=|:|là|la)?\\s*(\\d+(?:[.,]\\d+)?)\\s*([A-Za-zµμ%°\\/\\^0-9]+)?',
        id.length <= 2 ? '' : 'i'
      );
      const m = raw.match(rx);
      if (!m) continue;
      const rawVal = parseNumeric(m[2]);
      if (!Number.isFinite(rawVal) || rawVal < 0) continue;

      // Keep unit only if it actually looks like a unit (not a Vietnamese word like "ở", "thì", "có")
      let rawUnit = m[3] || '';
      if (rawUnit && !LAB_UNIT_RE.test(rawUnit) && !/^(s|sec|%|ratio|g|l|mm|cm|min|fl|pg)$/i.test(rawUnit)) {
        rawUnit = '';
      }

      const normU = normalizeUnitForRecord(ref, rawVal, rawUnit);
      const flag = grade(ref, normU.value, normU.unit);
      seen.add(id);
      results.push({
        id,
        name: meta.name,
        rawValue: rawVal,
        rawUnit: rawUnit || ref.unit,
        value: normU.value,
        unit: normU.unit,
        converted: normU.converted,
        flag,
        ref
      });
    }
    return results;
  }

  // Match a structured lab row name (from currentCaseData.can_lam_sang) to a single S2.3 test ID
  function matchRowToTestId(db, rowName, rowUnit) {
    if (!db || !rowName) return null;
    const raw = String(rowName).trim();
    const norm = stripDiacriticsKeepSpaces(raw);
    const unitNorm = cleanUnitToken(rowUnit);

    // Direct ID check (case-insensitive)
    const compactUpper = raw.toUpperCase().replace(/[^A-Z0-9_]/g, '_').replace(/_+/g, '_').replace(/^_|_$/g, '');
    if (Object.prototype.hasOwnProperty.call(db.tests, compactUpper)) return compactUpper;
    if (/^HB$/i.test(raw)) return 'HGB';
    if (/^RDW[\s_-]*CV$/i.test(raw)) return 'RDW_CV';
    if (/^RDW[\s_-]*SD$/i.test(raw)) return 'RDW_SD';
    if (/^RDW$/i.test(raw)) return unitNorm === 'fl' ? 'RDW_SD' : 'RDW_CV';
    if (/^R[\s_-]*APTT$/i.test(raw)) return 'RAPTT';
    if (/^R[\s_-]*TT$/i.test(raw)) return 'RTT';
    if (/^D[\s_-]*DIMER$/i.test(raw)) return unitNorm.includes('ddu') ? 'DD_DDU' : 'DD_FEU';
    if (/^NEU\s*%$|^NEU[\s_-]*PCT$|\bTRUNG TINH\s*%/i.test(raw)) return 'NEU_PCT';
    if (/^NEU\s*#$|^NEU[\s_-]*ABS$|\bANC\b/i.test(raw)) return 'NEU_ABS';
    if (/^LYM\s*%$|^LYM[\s_-]*PCT$/i.test(raw)) return 'LYM_PCT';
    if (/^LYM\s*#$|^LYM[\s_-]*ABS$/i.test(raw)) return 'LYM_ABS';
    if (/^MONO\s*%$|^MONO[\s_-]*PCT$/i.test(raw)) return 'MONO_PCT';
    if (/^MONO\s*#$|^MONO[\s_-]*ABS$/i.test(raw)) return 'MONO_ABS';
    if (/^EOS\s*%$|^EOS[\s_-]*PCT$/i.test(raw)) return 'EOS_PCT';
    if (/^EOS\s*#$|^EOS[\s_-]*ABS$/i.test(raw)) return 'EOS_ABS';
    if (/^BASO\s*%$|^BASO[\s_-]*PCT$/i.test(raw)) return 'BASO_PCT';
    if (/^BASO\s*#$|^BASO[\s_-]*ABS$/i.test(raw)) return 'BASO_ABS';
    if (/^RET\s*%$|^RET[\s_-]*PCT$|\bHONG CAU LUOI\b/i.test(norm)) return unitNorm === 'g/l' ? 'RET_ABS' : 'RET_PCT';
    if (/^RET\s*#$|^RET[\s_-]*ABS$/i.test(raw)) return 'RET_ABS';

    const ids = detectTestIds(db, raw, { maxIds: 3 });
    if (!ids.length) return null;
    if (ids.length === 1) return ids[0];
    // Disambiguate PCT vs ABS by unit
    if (unitNorm === '%') {
      const pctId = ids.find(x => x.endsWith('_PCT'));
      if (pctId) return pctId;
    }
    if (unitNorm === 'g/l') {
      const absId = ids.find(x => x.endsWith('_ABS'));
      if (absId) return absId;
    }
    return ids[0];
  }

  function evaluateLabRows(db, labRows, patient, lockedRefs) {
    if (!db || !Array.isArray(labRows) || !labRows.length) return [];
    const out = [];
    for (const row of labRows) {
      if (!row || !row.ten) continue;
      const id = matchRowToTestId(db, row.ten, row.don_vi);
      if (!id) continue;
      const ref = (lockedRefs && lockedRefs[id]) ? lockedRefs[id] : resolve(db, id, patient);
      if (!ref) continue;
      const valNum = parseNumeric(row.ket_qua);
      const normU = Number.isFinite(valNum) ? normalizeUnitForRecord(ref, valNum, row.don_vi) : { value: NaN, unit: row.don_vi || '', converted: false };
      const flag = Number.isFinite(normU.value) ? grade(ref, normU.value, normU.unit) : 'UNKNOWN';
      out.push({
        row,
        id,
        name: db.tests[id]?.name || row.ten,
        ref,
        refText: `${formatValue(ref)} ${ref.unit === 'text' ? '' : ref.unit}`.trim(),
        flag,
        value: normU.value,
        unit: normU.unit,
        converted: normU.converted
      });
    }
    return out;
  }

  // ══════════════════════════════════════════════════════════════════
  // 7. AI CONTEXT BUILDERS (create, locked refs, grade, assist)
  // ══════════════════════════════════════════════════════════════════
  function resolveWithSexFallback(db, id, patient, source) {
    const direct = resolve(db, id, patient, source);
    if (direct) return { records: [direct], other: [], usedFallbackSex: false };
    if (patient.sex === '*' && !patient.pregnant && !patient.preterm) {
      const mRec = resolve(db, id, { ...patient, sex: 'M' }, source);
      const fRec = resolve(db, id, { ...patient, sex: 'F' }, source);
      const recs = [mRec, fRec].filter(Boolean);
      if (recs.length) return { records: recs, other: [], usedFallbackSex: true };
    }
    const other = eligible(db, id, patient).filter(x => ['category', 'qualitative', 'template'].includes(x.kind));
    return { records: [], other, usedFallbackSex: false };
  }

  function formatRecordLine(db, id, r) {
    const src = db.sources[r.source];
    const srcLabel = src ? `${r.source} (${r.loc || ''})`.replace(/\s+\(\)/, '') : r.source;
    const sexTag = r.sex === '*' ? 'Chung' : formatSex(r.sex);
    const valText = formatValue(r);
    const unitText = r.unit === 'text' ? '' : ` ${r.unit}`;
    const noteText = r.note ? ` — ${r.note}` : '';
    return `- ${id} (${db.tests[id].name}): ${valText}${unitText} [${sexTag} | ${formatAge(r.age)} | ${r.ref} · ${srcLabel} · ${r.kind}]${noteText}`;
  }

  function collectRelevantExceptions(db, ids) {
    const idSet = new Set(ids);
    const lines = [];
    if (idSet.has('RAPTT')) {
      lines.push('rAPTT mặc định chỉ có ngưỡng >1,2 (không kết luận N theo chiều ngược lại). Hướng dẫn 2022 (guide) dùng 0,85–1,25.');
    }
    if (idSet.has('FVIII')) {
      lines.push('Yếu tố VIII người lớn có hai mốc mâu thuẫn trong C8; chỉ dùng khoảng khi chọn rõ labo (ví dụ source=nhs: 60–150%).');
    }
    if (idSet.has('TSAT') || idSet.has('FE') || idSet.has('TIBC')) {
      lines.push('TSAT, FE, TIBC cần đổi cùng đơn vị trước khi tính (1 µmol/L Fe ≈ 5,5845 µg/dL).');
    }
    if (idSet.has('DD_FEU') || idSet.has('DD_DDU')) {
      lines.push('Giữ riêng D-dimer FEU và DDU; không gộp hoặc tự đổi hai đơn vị này.');
    }
    if (idSet.has('IBIL')) {
      lines.push('IBIL chỉ có khoảng chung người lớn; tính từ TBIL − DBIL cùng mẫu/đơn vị, không trừ hai khoảng.');
    }
    return lines;
  }

  function buildCreateContext(db, opts = {}) {
    if (!db || !db.records || !db.ai?.create) return null;
    const topicId = opts.topicId || 'random';
    const customTopic = String(opts.customTopic || '').trim();
    const customIds = customTopic ? detectTestIds(db, customTopic, { maxIds: 12 }) : [];
    const normCustom = stripDiacriticsKeepSpaces(customTopic);
    const isHemaCustom = /\b(huyet hoc|thieu mau|tan mau|dong mau|hemophilia|thalassemia|bach cau|tieu cau|xuat huyet|sat|ferritin|tuy|nhom mau|coombs|hong cau|s2\.3|s23)\b/.test(normCustom);

    let selectedIds;
    let defaultPatient = opts.patient;
    if (topicId === 'hematology' || (topicId === 'custom' && (isHemaCustom || customIds.length > 0))) {
      selectedIds = [
        'RBC', 'HGB', 'HCT', 'MCV', 'MCH', 'MCHC', 'RDW_CV', 'PLT', 'WBC',
        'NEU_PCT', 'NEU_ABS', 'LYM_PCT', 'LYM_ABS', 'MONO_PCT', 'EOS_PCT', 'BASO_PCT',
        'RET_PCT', 'RET_ABS',
        'FE', 'TIBC', 'TSAT', 'FERR',
        'PT', 'INR', 'APTT', 'RAPTT', 'TT', 'FIB', 'DD_FEU',
        'LDH', 'HAPT', 'TBIL', 'DBIL', 'IBIL', 'HBA2', 'HBF', 'DAT',
        ...customIds
      ];
    } else if (topicId === 'pediatrics') {
      selectedIds = [
        'RBC', 'HGB', 'HCT', 'MCV', 'MCH', 'MCHC', 'PLT', 'WBC',
        'NEU_ABS', 'LYM_ABS', 'MONO_ABS', 'EOS_ABS', 'BASO_ABS',
        'PT', 'APTT', 'FIB', 'TT', 'FERR', 'TBIL', 'DBIL', 'CRP'
      ];
      if (!defaultPatient) defaultPatient = parsePatientProfile({ age: '5 tuổi', sex: '*' });
    } else {
      selectedIds = [
        'RBC', 'HGB', 'HCT', 'MCV', 'MCH', 'MCHC', 'PLT', 'WBC',
        'NEU_ABS', 'LYM_ABS', 'PT', 'INR', 'APTT', 'FIB',
        'NA', 'K', 'CL', 'CA', 'UREA', 'CREA', 'GLU_F', 'AST', 'ALT', 'CRP'
      ];
    }

    const patient = defaultPatient || parsePatientProfile({ text: customTopic });
    const uniqueIds = [...new Set(selectedIds)].filter(id => Object.prototype.hasOwnProperty.call(db.tests, id)).slice(0, 40);

    // Build via official makeContext API for schema compliance
    const ctx = makeContext(db, 'create', patient, uniqueIds);
    const lines = [];
    for (const item of ctx.tests) {
      if (item.reference) {
        lines.push(formatRecordLine(db, item.id, item.reference));
      } else {
        const fb = resolveWithSexFallback(db, item.id, patient);
        if (fb.records.length) {
          fb.records.forEach(r => lines.push(formatRecordLine(db, item.id, r)));
        } else if (fb.other.length) {
          lines.push(`- ${item.id} (${item.name}): [${fb.other[0].kind}] ${formatValue(fb.other[0])} (${fb.other[0].ref} · ${fb.other[0].source})`);
        }
      }
    }

    const exceptions = collectRelevantExceptions(db, uniqueIds);
    const parts = [
      `=== NGỮ CẢNH KHOẢNG THAM CHIẾU medsimproM S2.3 (v${db.version}) — TẠO CA ===`,
      `Hồ sơ tham chiếu mặc định: ${patient.ageLabel}, giới: ${patient.sex === '*' ? 'chưa chọn (nêu rõ cả Nam/Nữ)' : formatSex(patient.sex)}.`,
      `Lưu ý: Khi tạo bệnh nhân ở tuổi khác (đặc biệt trẻ em/sơ sinh/thai kỳ/sinh non), không dùng mốc người lớn; giữ đơn vị đúng chuẩn và không lấy trung bình ± SD làm giới hạn.`,
      `Quy tắc: ${ctx.instructions}`,
      `Không có dữ liệu ≠ N. ${ctx.missing}`,
      '',
      'Bảng mốc tham chiếu áp dụng:',
      ...lines
    ];
    if (exceptions.length) {
      parts.push('', 'Lưu ý ngoại lệ:', ...exceptions.map(e => '- ' + e));
    }
    if (Array.isArray(db.checks) && db.checks.length) {
      parts.push('', 'Kiểm tra nhất quán số học:', ...db.checks.map(c => '- ' + c));
    }
    return parts.join('\n');
  }

  function buildCaseLockedRefs(db, caseData, rawCaseText = '') {
    if (!db || !db.records) return null;
    const c = caseData || {};
    const combinedText = [c.benh_su, c.ly_do_nhap_vien, rawCaseText].filter(Boolean).join('\n');
    const patient = parsePatientProfile({
      age: c.tuoi,
      sex: c.gioi_tinh,
      text: combinedText
    });

    const labParts = [c.can_lam_sang_co_ban, rawCaseText];
    if (Array.isArray(c.can_lam_sang)) {
      c.can_lam_sang.forEach(r => {
        if (r && r.ten) labParts.push(`${r.ten} ${r.ket_qua ?? ''} ${r.don_vi ?? ''}`);
      });
    }
    const ids = detectTestIds(db, labParts.filter(Boolean).join('\n'), { maxIds: 40 });
    const refs = {};
    for (const id of ids) {
      const r = resolve(db, id, patient);
      if (r) refs[id] = r;
    }
    return {
      version: db.version,
      patient,
      refs
    };
  }

  function formatLockedRefsForTransform(db, locked) {
    if (!db || !locked || !locked.refs) return '';
    const entries = Object.entries(locked.refs);
    if (!entries.length) return '';
    const lines = entries.map(([id, r]) => `- ${id} (${db.tests[id]?.name || id}): ${formatValue(r)} ${r.unit === 'text' ? '' : r.unit} [${formatSex(r.sex)} | ${r.ref} · ${r.source}]`);
    return `KHOẢNG THAM CHIẾU S2.3 ĐÃ KHÓA THEO HỒ SƠ (${locked.patient.ageLabel}, ${formatSex(locked.patient.sex)}):\nChỉ dùng để điền/chuẩn hóa "khoang_tham_chieu" khi cùng đơn vị và văn bản gốc không ghi khoảng riêng:\n${lines.join('\n')}`;
  }

  function buildGradeContext(db, opts = {}) {
    if (!db || !db.records || !db.ai?.grade) return null;
    const caseData = opts.caseData || {};
    const rawCaseText = String(opts.rawCaseText || '');
    const studentAnswer = String(opts.studentAnswer || '');
    const answerKey = String(opts.answerKey || '');
    const lockedRefs = opts.lockedRefs || null;
    const isDatabaseCase = Boolean(opts.isDatabaseCase);

    const textForDetect = [
      caseData.can_lam_sang_co_ban || '',
      Array.isArray(caseData.can_lam_sang) ? caseData.can_lam_sang.map(r => `${r?.ten || ''} ${r?.ket_qua || ''} ${r?.don_vi || ''}`).join(' ; ') : '',
      rawCaseText,
      studentAnswer,
      answerKey
    ].join('\n');

    const detected = detectTestIds(db, textForDetect, { maxIds: 36 });
    const lockedIds = lockedRefs?.refs ? Object.keys(lockedRefs.refs) : [];
    const allIds = [...new Set([...lockedIds, ...detected])].slice(0, 36);

    if (!allIds.length && !isReferenceRangeQuery(studentAnswer + ' ' + answerKey, allIds)) {
      return null;
    }

    const patient = lockedRefs?.patient || parsePatientProfile({
      age: caseData.tuoi,
      sex: caseData.gioi_tinh,
      text: [caseData.benh_su, rawCaseText].filter(Boolean).join(' ')
    });

    const ctx = makeContext(db, 'grade', patient, allIds);
    const lines = [];
    for (const item of ctx.tests) {
      const lockedRec = lockedRefs?.refs?.[item.id] || null;
      const chosen = lockedRec || item.reference;
      if (chosen) {
        const suffix = lockedRec ? ' (ĐÃ KHÓA)' : '';
        lines.push(formatRecordLine(db, item.id, chosen) + suffix);
      } else {
        const fb = resolveWithSexFallback(db, item.id, patient);
        if (fb.records.length) {
          fb.records.forEach(r => lines.push(formatRecordLine(db, item.id, r)));
        } else if (fb.other.length) {
          lines.push(`- ${item.id} (${item.name}): [${fb.other[0].kind}] ${formatValue(fb.other[0])} (${fb.other[0].ref} · ${fb.other[0].source})`);
        }
      }
    }

    const gradedRows = evaluateLabRows(db, caseData.can_lam_sang, patient, lockedRefs?.refs);
    const flagLines = gradedRows.map(g => {
      const convNote = g.converted ? ` (quy đổi từ ${g.row.ket_qua} ${g.row.don_vi || ''})` : '';
      return `- ${g.id} (${g.row.ten}): ${g.value} ${g.unit}${convNote} → cờ tất định: ${g.flag} (mốc ${g.refText}, ${g.ref.ref})`;
    });

    const exceptions = collectRelevantExceptions(db, allIds);
    const parts = [
      `=== NGỮ CẢNH KHOẢNG THAM CHIẾU medsimproM S2.3 (v${db.version}) — CHẤM BÀI ===`,
      `Hồ sơ áp dụng: ${patient.ageLabel}, giới: ${formatSex(patient.sex)}${patient.pregnant ? ' (MANG THAI — không tự áp mốc)' : ''}${patient.preterm ? ' (SINH NON — không tự áp mốc)' : ''}.`,
      `Quy tắc chấm: ${ctx.instructions}`,
      `Nguyên tắc thiếu dữ liệu: ${ctx.missing}`
    ];

    if (isDatabaseCase) {
      parts.push('ƯU TIÊN SỐ 1 (Case CSDL): Nếu RAW_CASE_CONTENT hoặc OFFICIAL_ANSWER_KEY đã ghi rõ khoảng tham chiếu riêng, BẮT BUỘC ưu tiên khoảng của đề. Khoảng S2.3 dưới đây chỉ dùng để đối chiếu/bổ sung khi đề không ghi (và gắn nhãn [Tham khảo] nếu ngoài đề).');
    }

    if (lines.length) {
      parts.push('', 'Mốc tham chiếu (ưu tiên bản đã khóa):', ...lines);
    }
    if (flagLines.length) {
      parts.push('', 'Cờ L/N/H/UNKNOWN tính tất định từ bảng CLS của ca:', ...flagLines);
    }
    if (exceptions.length) {
      parts.push('', 'Lưu ý ngoại lệ:', ...exceptions.map(e => '- ' + e));
    }
    return parts.join('\n');
  }

  function buildAssistContext(db, opts = {}) {
    if (!db || !db.records || !db.ai?.assist) return null;
    const userText = String(opts.userText || '').trim();
    if (!userText) return null;

    const history = Array.isArray(opts.history) ? opts.history : [];
    const lastUserTurns = history.filter(m => m && m.role === 'user').slice(-2).map(m => m.content || '');
    const caseSummary = String(opts.caseSummary || '');
    const caseData = opts.caseData || null;
    const lockedRefs = opts.lockedRefs || null;

    const userIds = detectTestIds(db, userText, { maxIds: 24 });
    const historyIds = userIds.length ? [] : detectTestIds(db, lastUserTurns.join(' '), { maxIds: 12 });
    const caseIds = (userIds.length || historyIds.length) ? [] : detectTestIds(db, caseSummary, { maxIds: 16 });
    const detectedIds = userIds.length ? userIds : (historyIds.length ? historyIds : caseIds);

    const combinedQueryText = [userText, ...lastUserTurns].join(' ');
    const isRefQ = isReferenceRangeQuery(userText, userIds) || (isReferenceRangeQuery(userText, detectedIds) && detectedIds.length > 0);
    const followUpRef = /\b(con o nu|con nu|con nam|con tre em|be \d+|so sinh|thi sao|con binh thuong|con moc)\b/.test(stripDiacriticsKeepSpaces(userText)) &&
      (historyIds.length > 0 || isReferenceRangeQuery(combinedQueryText, historyIds));

    if (!isRefQ && !followUpRef && userIds.length === 0) {
      return null;
    }

    // Resolve patient profile: userText -> recent user turns -> caseData -> default adult '*'
    const userProfile = parsePatientProfile({ text: userText });
    const histProfile = parsePatientProfile({ text: lastUserTurns.join(' ') });
    const caseProfile = caseData
      ? parsePatientProfile({ age: caseData.tuoi, sex: caseData.gioi_tinh, text: [caseData.benh_su, caseSummary].filter(Boolean).join(' ') })
      : (lockedRefs?.patient || null);

    let patient;
    if (userProfile.ageSpecified || userProfile.sexSpecified || userProfile.pregnant || userProfile.preterm) {
      patient = {
        ...userProfile,
        ageLabel: userProfile.ageSpecified ? userProfile.ageLabel : (caseProfile?.ageLabel || histProfile.ageLabel),
        birth: userProfile.ageSpecified ? userProfile.birth : (caseProfile?.birth || histProfile.birth),
        sex: userProfile.sexSpecified ? userProfile.sex : (caseProfile?.sex || histProfile.sex || '*'),
        ageSpecified: userProfile.ageSpecified || Boolean(caseProfile?.ageSpecified) || histProfile.ageSpecified,
        sexSpecified: userProfile.sexSpecified || Boolean(caseProfile?.sexSpecified) || histProfile.sexSpecified
      };
    } else if (caseProfile) {
      patient = caseProfile;
    } else if (histProfile.ageSpecified || histProfile.sexSpecified || histProfile.pregnant || histProfile.preterm) {
      patient = histProfile;
    } else {
      patient = userProfile;
    }

    // General reference-range question with no specific test detected
    if (!detectedIds.length) {
      const panelList = Object.entries(db.panels || {}).map(([k, v]) => `- ${k}: ${v}`).join('\n');
      return [
        `=== NGỮ CẢNH KHOẢNG THAM CHIẾU medsimproM S2.3 (v${db.version}) — HỖ TRỢ ===`,
        `Quy tắc: ${db.ai.assist}`,
        `Nguyên tắc thiếu dữ liệu: ${db.policy.missing}`,
        'Hệ thống đang có dữ liệu khoảng tham chiếu Huyết học S2.3 gồm 14 nhóm xét nghiệm:',
        panelList,
        'Hãy hỏi lại người dùng muốn tra chỉ số nào, tuổi (hoặc ngày sinh/ngày lấy mẫu) và giới tính để tra đúng mốc; đồng thời gợi ý họ có thể mở nút "Bảng tổng hợp" ngay trên thanh menu để tra cứu đầy đủ.'
      ].join('\n');
    }

    const idsToQuery = [...new Set(detectedIds)].slice(0, 24);
    const ctx = makeContext(db, 'assist', patient, idsToQuery);

    const refLines = [];
    const panelHints = new Set();
    for (const item of ctx.tests) {
      if (item.hint) panelHints.add(item.hint);
      if (patient.pregnant || patient.preterm) {
        refLines.push(`- ${item.id} (${item.name}): KHÔNG tự áp mốc tự động vì hồ sơ ${patient.pregnant ? 'mang thai' : 'sinh non'}.`);
        continue;
      }
      const lockedRec = (caseData && !userProfile.ageSpecified && !userProfile.sexSpecified && lockedRefs?.refs?.[item.id]) || null;
      if (lockedRec) {
        refLines.push(formatRecordLine(db, item.id, lockedRec) + ' (đã khóa theo ca)');
      } else if (item.reference) {
        refLines.push(formatRecordLine(db, item.id, item.reference));
      } else {
        const fb = resolveWithSexFallback(db, item.id, patient);
        if (fb.records.length) {
          fb.records.forEach(r => refLines.push(formatRecordLine(db, item.id, r)));
        } else if (fb.other.length) {
          fb.other.forEach(o => {
            refLines.push(`- ${item.id} (${item.name}): [${o.kind}] ${formatValue(o)} (${o.ref} · ${o.source}${o.loc ? ' ' + o.loc : ''})${o.note ? ' — ' + o.note : ''}`);
          });
        } else {
          refLines.push(`- ${item.id} (${item.name}): Không có mốc tự động khớp tuổi/giới này trong S2.3.`);
        }
      }
    }

    const evals = evaluateMentionedValues(db, userText, patient, idsToQuery);
    const evalLines = evals.map(ev => {
      const convNote = ev.converted ? ` (đã đổi từ ${ev.rawValue} ${ev.rawUnit})` : '';
      return `- ${ev.id} = ${ev.value} ${ev.unit}${convNote} → cờ tất định: ${ev.flag} (so với ${formatValue(ev.ref)} ${ev.ref.unit}, ${ev.ref.ref})`;
    });

    const exceptions = collectRelevantExceptions(db, idsToQuery);
    const parts = [
      `=== NGỮ CẢNH KHOẢNG THAM CHIẾU medsimproM S2.3 (v${db.version}) — HỖ TRỢ ===`,
      `Hồ sơ nhận diện: ${patient.ageLabel}, giới: ${patient.sex === '*' ? 'chưa rõ (hiển thị cả Nam & Nữ nếu có)' : formatSex(patient.sex)}${patient.pregnant ? ' · MANG THAI' : ''}${patient.preterm ? ' · SINH NON' : ''}.`,
      `Lưu ý: Khi trả lời khoảng tham chiếu, trích rõ giá trị, đơn vị, nguồn và mã ref (VD: S23-0008 · VN 4.29). Nếu có cờ tất định bên dưới, dùng đúng cờ đó (không tự tính lại khác đi). Nhắc ngắn gọn người dùng có thể mở nút "Bảng tổng hợp" để xem đầy đủ hoặc đổi tuổi/giới/nguồn.`,
      `Quy tắc: ${ctx.instructions}`,
      `Nguyên tắc thiếu dữ liệu: ${ctx.missing}`,
      '',
      'Mốc tham chiếu khớp truy vấn:',
      ...refLines
    ];

    if (evalLines.length) {
      parts.push('', 'Đánh giá tất định các con số người dùng nêu:', ...evalLines);
    }
    if (exceptions.length) {
      parts.push('', 'Lưu ý ngoại lệ:', ...exceptions.map(e => '- ' + e));
    }
    if (panelHints.size) {
      parts.push('', 'Gợi ý đọc nhóm xét nghiệm:', ...[...panelHints].slice(0, 4).map(h => '- ' + h));
    }
    return parts.join('\n');
  }

  return {
    // Core engine (parity with reference.mjs)
    eligible,
    resolve,
    grade,
    makeContext,
    // Formatting & display
    normalizeText,
    formatValue,
    formatAge,
    formatSex,
    getRecordTag,
    // Parsing & detection
    parsePatientProfile,
    detectTestIds,
    isReferenceRangeQuery,
    // Unit conversion & deterministic evaluation
    normalizeUnitForRecord,
    evaluateMentionedValues,
    evaluateLabRows,
    // AI context builders
    buildCreateContext,
    buildCaseLockedRefs,
    formatLockedRefsForTransform,
    buildGradeContext,
    buildAssistContext
  };
});
