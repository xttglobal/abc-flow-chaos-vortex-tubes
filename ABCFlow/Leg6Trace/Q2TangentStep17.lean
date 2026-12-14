/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState18
import ABCFlow.Leg6Data.Q2TangentState17
import ABCFlow.Leg6Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(-18060349234145 : ℚ) / 1152921504606846976, (-17894783747365 : ℚ) / 1152921504606846976⟩, ⟨(-11040701415759 : ℚ) / 576460752303423488, (-5175460393719 : ℚ) / 288230376151711744⟩, ⟨(-206202030741 : ℚ) / 144115188075855872, (-26716314135 : ℚ) / 36028797018963968⟩], ![⟨(-74088307663919 : ℚ) / 576460752303423488, (-130796565963675 : ℚ) / 1152921504606846976⟩, ⟨(140393794221871 : ℚ) / 576460752303423488, (159264852712691 : ℚ) / 576460752303423488⟩, ⟨(378996527520149 : ℚ) / 1152921504606846976, (430976378664445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg6Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
