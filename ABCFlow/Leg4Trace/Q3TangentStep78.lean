/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState79
import ABCFlow.Leg4Data.Q3TangentState78
import ABCFlow.Leg4Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(78198680237533 : ℚ) / 576460752303423488, (86294291081379 : ℚ) / 576460752303423488⟩, ⟨(-103368633138869 : ℚ) / 576460752303423488, (-201203323761451 : ℚ) / 1152921504606846976⟩, ⟨(-36218457117121 : ℚ) / 288230376151711744, (-111519791548189 : ℚ) / 1152921504606846976⟩], ![⟨(293619669530141 : ℚ) / 576460752303423488, (42914901863315 : ℚ) / 72057594037927936⟩, ⟨(-1013468429454385 : ℚ) / 1152921504606846976, (-943239422445759 : ℚ) / 1152921504606846976⟩, ⟨(-252346228289897 : ℚ) / 1152921504606846976, (-49579319267203 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg4Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
