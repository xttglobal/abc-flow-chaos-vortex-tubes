/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState22
import ABCFlow.M0QuadraticData.TangentState21
import ABCFlow.M0QuadraticTrace.Step21

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step21 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(-2744903944051 : ℚ) / 1152921504606846976, (-2418673545395 : ℚ) / 1152921504606846976⟩, ⟨(349971315761 : ℚ) / 1152921504606846976, (97041096819 : ℚ) / 288230376151711744⟩, ⟨(-2679763730723 : ℚ) / 1152921504606846976, (-2430818070937 : ℚ) / 1152921504606846976⟩], ![⟨(75807281524417 : ℚ) / 1152921504606846976, (83883973597515 : ℚ) / 1152921504606846976⟩, ⟨(538041129584029 : ℚ) / 1152921504606846976, (565732688154917 : ℚ) / 1152921504606846976⟩, ⟨(65822771952975 : ℚ) / 144115188075855872, (555637157413767 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts M0QuadraticTrace.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
