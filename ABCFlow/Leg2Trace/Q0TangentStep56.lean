/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState57
import ABCFlow.Leg2Data.Q0TangentState56
import ABCFlow.Leg2Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(412402151192781 : ℚ) / 1152921504606846976, (467754520095033 : ℚ) / 1152921504606846976⟩, ⟨(-202189970539525 : ℚ) / 576460752303423488, (-175141464385839 : ℚ) / 576460752303423488⟩, ⟨(315006525628441 : ℚ) / 1152921504606846976, (359265437892327 : ℚ) / 1152921504606846976⟩], ![⟨(1204880438371657 : ℚ) / 576460752303423488, (2745361873405879 : ℚ) / 1152921504606846976⟩, ⟨(-1405998373491681 : ℚ) / 576460752303423488, (-2489549379486005 : ℚ) / 1152921504606846976⟩, ⟨(1745902124682307 : ℚ) / 1152921504606846976, (2062087285363631 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg2Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
