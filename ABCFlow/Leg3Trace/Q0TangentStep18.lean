/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState19
import ABCFlow.Leg3Data.Q0TangentState18
import ABCFlow.Leg3Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(834812868383 : ℚ) / 576460752303423488, (953703197739 : ℚ) / 576460752303423488⟩, ⟨(-5420596687 : ℚ) / 18014398509481984, (-289941347265 : ℚ) / 1152921504606846976⟩, ⟨(1925379279171 : ℚ) / 1152921504606846976, (263105744933 : ℚ) / 144115188075855872⟩], ![⟨(-98242988167573 : ℚ) / 1152921504606846976, (-83868825538403 : ℚ) / 1152921504606846976⟩, ⟨(-485999521767273 : ℚ) / 1152921504606846976, (-458406624601753 : ℚ) / 1152921504606846976⟩, ⟨(-452492306013207 : ℚ) / 1152921504606846976, (-425169438597541 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg3Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
