/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState71
import ABCFlow.N0ReturnData.Q2TangentState70
import ABCFlow.N0ReturnTrace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(313422512358413 : ℚ) / 1152921504606846976, (360560914718307 : ℚ) / 1152921504606846976⟩, ⟨(-87673287919207 : ℚ) / 288230376151711744, (-306066328854693 : ℚ) / 1152921504606846976⟩, ⟨(99186890882499 : ℚ) / 1152921504606846976, (38860407777615 : ℚ) / 288230376151711744⟩], ![⟨(758780185393805 : ℚ) / 576460752303423488, (1802552818483107 : ℚ) / 1152921504606846976⟩, ⟨(-1032586464727319 : ℚ) / 576460752303423488, (-1777295210597417 : ℚ) / 1152921504606846976⟩, ⟨(942841048855941 : ℚ) / 1152921504606846976, (1239893429613631 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.N0ReturnTrace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
