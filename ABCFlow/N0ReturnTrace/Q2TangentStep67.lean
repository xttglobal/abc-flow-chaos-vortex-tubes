/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState68
import ABCFlow.N0ReturnData.Q2TangentState67
import ABCFlow.N0ReturnTrace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(112778613270831 : ℚ) / 288230376151711744, (127170746171833 : ℚ) / 288230376151711744⟩, ⟨(-489773126579797 : ℚ) / 1152921504606846976, (-435967949582533 : ℚ) / 1152921504606846976⟩, ⟨(264086558836841 : ℚ) / 1152921504606846976, (326658165186969 : ℚ) / 1152921504606846976⟩], ![⟨(1168461458542951 : ℚ) / 576460752303423488, (83911892002339 : ℚ) / 36028797018963968⟩, ⟨(-2946062764575987 : ℚ) / 1152921504606846976, (-1301870373485731 : ℚ) / 576460752303423488⟩, ⟨(902323079971069 : ℚ) / 576460752303423488, (2138377305720805 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.N0ReturnTrace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
