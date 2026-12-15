// The lifts data/operations.json names: each turns a fixture case's inputs,
// in `case_inputs` order, into the inputs of the verb that binds it, so one
// case speaks to evaluate(circumstances) as well as to the verb it was
// written for. Plain functions over JSON, no dependencies.

const NM_IN_M = 1852;

// A fact record is self's, and nothing else is in view.
const factsAsSelf = (facts) => ({ self: { fact: facts } });

// A two-vessel situation as circumstances: the pair's in-sight, where given,
// becomes a detection on her, self's bearing of her and the pair's range ride on her,
// the rest of the pair's geometry joins hers, and the pair's environment is
// the conditions.
function circumstancesOf(s) {
  const { 'geo:in_sight': inSight, 'geo:range_m': rangeM, ...pairGeo } = s.pair?.geo ?? {};
  const { 'geo:rel_bearing_deg': bearing, ...selfGeo } = s.self.geo ?? {};
  const other = {};
  // Absent in-sight stays absent: no detection, as evaluateCircumstances reads it.
  if (inSight !== undefined) other.detected = inSight ? { visual: true } : { radar: true };
  other.fact = s.other.fact;
  other.geo = { ...s.other.geo, ...pairGeo };
  if (bearing !== undefined) other.bearing_deg = bearing;
  if (rangeM !== undefined) other.range_nm = rangeM / NM_IN_M;
  if (s.other.kin) other.kin = s.other.kin;
  if (s.other.act) other.act = s.other.act;
  if (s.other.hist) other.hist = s.other.hist;
  const self = { ...s.self };
  if (Object.keys(selfGeo).length) self.geo = selfGeo;
  else delete self.geo;
  const c = { self, others: [other] };
  if (s.pair?.env !== undefined) c.conditions = s.pair.env;
  return c;
}

export const lifts = { factsAsSelf, circumstancesOf };

// The case's inputs under `case_inputs`, lifted when the binding names a lift.
export function verbInputs(binding, c) {
  const args = binding.case_inputs.map((k) => c[k]);
  if (!binding.lift) return args;
  const lift = lifts[binding.lift];
  if (!lift) throw new Error(`no lift named ${binding.lift} in scripts/lifts.mjs`);
  return [lift(...args)];
}
