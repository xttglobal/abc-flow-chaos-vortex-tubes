/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState70
import ABCFlow.Leg4Data.Q0TangentState69
import ABCFlow.Leg4Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(401006380572289 : ℚ) / 1152921504606846976, (114457550974737 : ℚ) / 288230376151711744⟩, ⟨(-444999730773263 : ℚ) / 1152921504606846976, (-391191655852885 : ℚ) / 1152921504606846976⟩, ⟨(224184020676559 : ℚ) / 1152921504606846976, (286262510805191 : ℚ) / 1152921504606846976⟩], ![⟨(1007437117697803 : ℚ) / 576460752303423488, (2351631042038941 : ℚ) / 1152921504606846976⟩, ⟨(-2600759001914747 : ℚ) / 1152921504606846976, (-566292414951381 : ℚ) / 288230376151711744⟩, ⟨(1551134128473203 : ℚ) / 1152921504606846976, (938794990940029 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg4Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
