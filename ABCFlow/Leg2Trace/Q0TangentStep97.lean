/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState98
import ABCFlow.Leg2Data.Q0TangentState97
import ABCFlow.Leg2Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-238793356595195 : ℚ) / 1152921504606846976, (-113908201239333 : ℚ) / 576460752303423488⟩, ⟨(-1123534042237049 : ℚ) / 1152921504606846976, (-1098701895098029 : ℚ) / 1152921504606846976⟩, ⟨(-1170592191508695 : ℚ) / 1152921504606846976, (-1148902679989513 : ℚ) / 1152921504606846976⟩], ![⟨(-427475575794137 : ℚ) / 576460752303423488, (-823984441315455 : ℚ) / 1152921504606846976⟩, ⟨(-2161583707347543 : ℚ) / 576460752303423488, (-4204319218936957 : ℚ) / 1152921504606846976⟩, ⟨(-4375591684676307 : ℚ) / 1152921504606846976, (-4264822175728829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg2Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
