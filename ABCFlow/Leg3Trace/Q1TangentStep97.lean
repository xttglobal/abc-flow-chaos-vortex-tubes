/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState98
import ABCFlow.Leg3Data.Q1TangentState97
import ABCFlow.Leg3Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-226346313270675 : ℚ) / 1152921504606846976, (-214505736941965 : ℚ) / 1152921504606846976⟩, ⟨(-267071721907007 : ℚ) / 288230376151711744, (-262205725250677 : ℚ) / 288230376151711744⟩, ⟨(-69761854138715 : ℚ) / 72057594037927936, (-545331176074171 : ℚ) / 576460752303423488⟩], ![⟨(-859194853053571 : ℚ) / 1152921504606846976, (-822287559240853 : ℚ) / 1152921504606846976⟩, ⟨(-1084868530122269 : ℚ) / 288230376151711744, (-2119847826305105 : ℚ) / 576460752303423488⟩, ⟨(-2203734802177919 : ℚ) / 576460752303423488, (-4276307562110621 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg3Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
