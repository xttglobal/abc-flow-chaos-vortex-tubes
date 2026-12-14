/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState6
import ABCFlow.N0ReturnData.Q0TangentState5
import ABCFlow.N0ReturnTrace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-615260586859 : ℚ) / 1152921504606846976, (-126258891967 : ℚ) / 288230376151711744⟩, ⟨(-2006683428029 : ℚ) / 1152921504606846976, (-1952534959629 : ℚ) / 1152921504606846976⟩, ⟨(986304056525 : ℚ) / 1152921504606846976, (1140110778641 : ℚ) / 1152921504606846976⟩], ![⟨(-365065842056759 : ℚ) / 1152921504606846976, (-351477562731147 : ℚ) / 1152921504606846976⟩, ⟨(-50745558854717 : ℚ) / 576460752303423488, (-54913905411233 : ℚ) / 1152921504606846976⟩, ⟨(-95476324906541 : ℚ) / 1152921504606846976, (-73801424105381 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.N0ReturnTrace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
