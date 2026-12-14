/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState3
import ABCFlow.Leg4Trace.Q2TangentStep1
import ABCFlow.Leg4Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-79969722851 : ℚ) / 144115188075855872, (-152962555911 : ℚ) / 288230376151711744⟩, ⟨(-1622376006105 : ℚ) / 1152921504606846976, (-1546082910767 : ℚ) / 1152921504606846976⟩, ⟨(91180667007 : ℚ) / 288230376151711744, (549658724123 : ℚ) / 1152921504606846976⟩], ![⟨(-189235662980745 : ℚ) / 576460752303423488, (-11763110030437 : ℚ) / 36028797018963968⟩, ⟨(38815115853437 : ℚ) / 1152921504606846976, (1364942904743 : ℚ) / 18014398509481984⟩, ⟨(-9921012401673 : ℚ) / 288230376151711744, (-12759094930399 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg4Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
