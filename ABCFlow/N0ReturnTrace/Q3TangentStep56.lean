/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState57
import ABCFlow.N0ReturnData.Q3TangentState56
import ABCFlow.N0ReturnTrace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(442682268277073 : ℚ) / 1152921504606846976, (125558371518907 : ℚ) / 288230376151711744⟩, ⟨(-108498405694951 : ℚ) / 288230376151711744, (-375827090805447 : ℚ) / 1152921504606846976⟩, ⟨(84504876094153 : ℚ) / 288230376151711744, (12050869730603 : ℚ) / 36028797018963968⟩], ![⟨(2430007373229811 : ℚ) / 1152921504606846976, (2769068134901431 : ℚ) / 1152921504606846976⟩, ⟨(-2832928116850561 : ℚ) / 1152921504606846976, (-313414038827803 : ℚ) / 144115188075855872⟩, ⟨(1759327804836713 : ℚ) / 1152921504606846976, (2078335338845655 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.N0ReturnTrace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
