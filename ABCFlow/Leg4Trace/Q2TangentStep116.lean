/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState117
import ABCFlow.Leg4Data.Q2TangentState116
import ABCFlow.Leg4Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(92595645842643 : ℚ) / 1152921504606846976, (114026382059609 : ℚ) / 1152921504606846976⟩, ⟨(-78694424615177 : ℚ) / 576460752303423488, (-116567220214173 : ℚ) / 1152921504606846976⟩, ⟨(-300341258067983 : ℚ) / 1152921504606846976, (-284438998260147 : ℚ) / 1152921504606846976⟩], ![⟨(418523393409349 : ℚ) / 1152921504606846976, (507268353141219 : ℚ) / 1152921504606846976⟩, ⟨(-128762615452111 : ℚ) / 288230376151711744, (-175684463110511 : ℚ) / 576460752303423488⟩, ⟨(-34011410602295 : ℚ) / 36028797018963968, (-1034480931803551 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg4Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
