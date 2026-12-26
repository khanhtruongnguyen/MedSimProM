import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import * as core from '../assets/reference.mjs';

const require = createRequire(import.meta.url);
const helper = require('../assets/reference-helper.js');

const db = JSON.parse(readFileSync(new URL('../assets/medsimproM_S23.json', import.meta.url), 'utf8'));

// ── 1. Original medsimproM_S23 test.mjs checks against assets/reference.mjs ──
const adult = { birth: '2001-02-28', at: '2026-01-01', sex: 'M' };
const child = { birth: '2025-01-15', at: '2025-10-15', sex: 'M' };

for (const r of db.records) {
  assert(db.sources[r.source] && db.tests[r.id], `Missing source/test for ${r.ref}`);
  if (r.kind !== 'range') continue;
  for (const k of ['low', 'high']) {
    if (r[k] != null) {
      assert.equal(core.grade(r, r[k], r.unit), r.open ? (k === 'low' ? 'L' : 'H') : 'N', r.ref);
      assert.equal(helper.grade(r, r[k], r.unit), core.grade(r, r[k], r.unit), `Parity fail ${r.ref}`);
    }
  }
  assert.equal(core.grade(r, 0, 'bad'), 'UNKNOWN');
  assert.equal(helper.grade(r, 0, 'bad'), 'UNKNOWN');
}

for (const p of [child, adult]) {
  const r1 = core.resolve(db, 'HGB', p);
  const r2 = helper.resolve(db, 'HGB', p);
  assert.deepEqual(r2, r1);
  assert.equal(r1.low, p === child ? 105 : 139);
  assert.equal(core.grade(r1, null, 'g/L'), 'UNKNOWN');
  assert.equal(helper.grade(r2, null, 'g/L'), 'UNKNOWN');
}

assert.equal(core.resolve(db, 'HGB', { ...adult, sex: 'F' }).low, 125);
assert.equal(core.resolve(db, 'HGB', { ...adult, sex: undefined }), null);
assert.equal(core.resolve(db, 'HGB', { ...child, at: '2025-02-30' }), null);
assert.equal(core.resolve(db, 'HGB', { ...child, preterm: true }), null);
assert.equal(core.resolve(db, 'PLT', adult).high, 500);
assert.equal(core.resolve(db, 'PLT', adult, 'VN').high, 385);
assert.equal(core.resolve(db, 'FVIII', adult), null);
assert.equal(core.resolve(db, 'FVIII', adult, 'nhs').low, 60);
assert.equal(core.grade(core.resolve(db, 'RAPTT', adult), 1.23, 'ratio'), 'H');
assert.equal(core.grade(core.resolve(db, 'RAPTT', adult), 1.2, 'ratio'), 'UNKNOWN');
assert.equal(core.grade(core.resolve(db, 'RAPTT', adult, 'guide'), 1.23, 'ratio'), 'N');
assert.equal(core.grade(core.resolve(db, 'DD_FEU', adult), 500, 'ng/mL_FEU'), 'H');
assert.equal(core.grade(core.resolve(db, 'DD_FEU', adult), 250, 'ng/mL_DDU'), 'UNKNOWN');
assert.equal(core.resolve(db, 'FIX', child).low, 46);
assert.equal(core.resolve(db, 'RBC', { birth: '2024-02-29', at: '2042-02-28', sex: 'F' }).source, 'VN');
assert.equal(core.resolve(db, 'ABO', adult), null);
assert.equal(core.makeContext(db, 'assist', child, ['ABO']).tests[0].other[0].kind, 'category');
assert.equal(new Set(db.records.map(x => x.ref)).size, db.records.length);
assert.equal(core.grade(core.resolve(db, 'APTT_DELTA', adult), 8.1, 's'), 'H');
assert.equal(core.grade(core.resolve(db, 'TT_DELTA', adult), 5, 's'), 'UNKNOWN');
assert.equal(core.grade(core.resolve(db, 'IBIL', adult), 9, 'µmol/L'), 'N');
assert.equal(core.resolve(db, 'IBIL', child), null);
assert.equal(core.resolve(db, 'FRAG_50', child), null);

// ── 2. Full age coverage & helper parity checks ──
for (const sex of ['M', 'F']) {
  for (let i = 0; i <= 18 * 12; i++) {
    const p = { birth: '2000-01-01', at: new Date(Date.UTC(2000, i, 1)).toISOString().slice(0, 10), sex };
    for (const id of 'RBC HCT HGB PLT WBC NEU_ABS LYM_ABS MONO_ABS EOS_ABS BASO_ABS MCV MCH MCHC PT APTT FIB TT FERR'.split(' ')) {
      const a = core.resolve(db, id, p);
      const b = helper.resolve(db, id, p);
      assert(a, `${id} ${i}`);
      assert.deepEqual(b, a, `Helper resolve parity fail: ${id} ${i}`);
    }
  }
}
assert.deepEqual(
  helper.makeContext(db, 'assist', child, ['HGB', 'ABO']),
  core.makeContext(db, 'assist', child, ['HGB', 'ABO'])
);

// ── 3. parsePatientProfile tests ──
const pChild = helper.parsePatientProfile({ text: 'bé trai 9 tháng' });
assert.equal(pChild.sex, 'M');
assert.equal(pChild.ageSpecified, true);
assert.equal(helper.resolve(db, 'HGB', pChild).low, 105);

const pWoman = helper.parsePatientProfile({ text: 'nữ 25 tuổi' });
assert.equal(pWoman.sex, 'F');
assert.equal(helper.resolve(db, 'HGB', pWoman).low, 125);

const pPreg = helper.parsePatientProfile({ text: 'phụ nữ mang thai 28 tuổi' });
assert.equal(pPreg.pregnant, true);
assert.equal(pPreg.sex, 'F');
assert.equal(helper.resolve(db, 'HGB', pPreg), null);

const pPreterm = helper.parsePatientProfile({ text: 'trẻ sinh non 10 ngày tuổi' });
assert.equal(pPreterm.preterm, true);
assert.equal(helper.resolve(db, 'HGB', pPreterm), null);

const pNeo = helper.parsePatientProfile({ text: 'trẻ sơ sinh' });
assert.equal(pNeo.ageSpecified, true);
assert.equal(pNeo.birth, '2025-12-30');

// ── 4. False-positive protection tests ──
const fpTexts = [
  'tạo ca lâm sàng đau ngực',
  'ca này k có sốt',
  'ct ngực bt',
  'bệnh nhân nam 50 tuổi khó thở khi gắng sức',
  'giải thích cơ chế tác dụng thuốc chẹn beta'
];
for (const txt of fpTexts) {
  const ids = helper.detectTestIds(db, txt);
  assert.deepEqual(ids, [], `False positive test detection for "${txt}": got ${ids}`);
  assert.equal(helper.buildAssistContext(db, { userText: txt }), null, `Unexpected assist context for "${txt}"`);
}

// ── 5. True-positive short uppercase lab notation detection ──
const tpShort = helper.detectTestIds(db, 'K+ = 3.1 mmol/L, Na 132 mmol/L, Ca 2.0 mmol/L, PT 16s');
assert(tpShort.includes('K') && tpShort.includes('NA') && tpShort.includes('CA') && tpShort.includes('PT'), `Expected short lab codes, got ${tpShort}`);

// ── 6. Reference-range assist context & deterministic grading tests ──
const ctxChildHgb = helper.buildAssistContext(db, { userText: 'HGB 98 g/L ở bé trai 9 tháng có thấp không?' });
assert(ctxChildHgb && ctxChildHgb.includes('105') && ctxChildHgb.includes('cờ tất định: L'), `Child HGB context failed:\n${ctxChildHgb}`);

const ctxUnitConv = helper.buildAssistContext(db, { userText: 'HGB 9.8 g/dL ở bé trai 9 tháng có thấp không?' });
assert(ctxUnitConv && ctxUnitConv.includes('98 g/L') && ctxUnitConv.includes('cờ tất định: L'), `Unit conversion failed:\n${ctxUnitConv}`);

const ctxAdultBothSex = helper.buildAssistContext(db, { userText: 'khoảng tham chiếu HGB người lớn' });
assert(ctxAdultBothSex && ctxAdultBothSex.includes('139–163') && ctxAdultBothSex.includes('125–145'), `Adult both-sex HGB failed:\n${ctxAdultBothSex}`);

const ctxRaptt = helper.buildAssistContext(db, { userText: 'rAPTT 1.23 có kéo dài không?' });
assert(ctxRaptt && ctxRaptt.includes('cờ tất định: H') && ctxRaptt.includes('guide'), `rAPTT context failed:\n${ctxRaptt}`);

const ctxFollowUp = helper.buildAssistContext(db, {
  userText: 'còn ở nữ thì sao?',
  history: [{ role: 'user', content: 'khoảng tham chiếu HGB nam 25 tuổi?' }]
});
assert(ctxFollowUp && ctxFollowUp.includes('125–145'), `Follow-up context failed:\n${ctxFollowUp}`);

const ctxGeneral = helper.buildAssistContext(db, { userText: 'xem bảng tổng hợp khoảng tham chiếu' });
assert(ctxGeneral && ctxGeneral.includes('Bảng tổng hợp') && ctxGeneral.includes('14 nhóm'), `General ref query failed:\n${ctxGeneral}`);

const ctxPregnant = helper.buildAssistContext(db, { userText: 'khoảng tham chiếu HGB phụ nữ mang thai' });
assert(ctxPregnant && ctxPregnant.includes('KHÔNG tự áp mốc tự động'), `Pregnant guardrail failed:\n${ctxPregnant}`);

// ── 7. Create / Locked / Grade context tests ──
const createHema = helper.buildCreateContext(db, { topicId: 'hematology' });
assert(createHema && createHema.includes('HGB') && createHema.includes('FERR') && createHema.includes('HCT (L/L)'), 'Create hematology context missing expected sections');

const caseSample = {
  tuoi: 25,
  gioi_tinh: 'Nữ',
  benh_su: 'Mệt mỏi, kinh kéo dài.',
  can_lam_sang_co_ban: 'HGB 84 g/L, MCV 75 fL, Ferritin 8 µg/L, PLT 420 G/L',
  can_lam_sang: [
    { ten: 'HGB', ket_qua: '84', don_vi: 'g/L', khoang_tham_chieu: '', bat_thuong: false },
    { ten: 'MCV', ket_qua: '75', don_vi: 'fL', khoang_tham_chieu: '', bat_thuong: false }
  ]
};
const locked = helper.buildCaseLockedRefs(db, caseSample);
assert.equal(locked.patient.sex, 'F');
assert.equal(locked.refs.HGB.low, 125);
assert.equal(locked.refs.MCV.low, 80);

const gradedRows = helper.evaluateLabRows(db, caseSample.can_lam_sang, locked.patient, locked.refs);
assert.equal(gradedRows.find(x => x.id === 'HGB').flag, 'L');
assert.equal(gradedRows.find(x => x.id === 'MCV').flag, 'L');

const gradeCtx = helper.buildGradeContext(db, {
  caseData: caseSample,
  studentAnswer: 'Thiếu máu hồng cầu nhỏ nhược sắc, HGB thấp',
  answerKey: 'Thiếu máu thiếu sắt',
  lockedRefs: locked,
  isDatabaseCase: false
});
assert(gradeCtx && gradeCtx.includes('(ĐÃ KHÓA)') && gradeCtx.includes('cờ tất định: L'), `Grade context failed:\n${gradeCtx}`);

const dbGradeCtx = helper.buildGradeContext(db, {
  caseData: caseSample,
  rawCaseText: 'HGB 84 g/L (BT 120-160)',
  studentAnswer: 'HGB thấp',
  answerKey: 'Thiếu máu',
  lockedRefs: locked,
  isDatabaseCase: true
});
assert(dbGradeCtx && dbGradeCtx.includes('ƯU TIÊN SỐ 1 (Case CSDL)'), `DB grade priority missing:\n${dbGradeCtx}`);

console.log('ALL reference tests passed (parity, parsing, false-positive guards, unit conversion, grading, create/grade/assist contexts)!');
