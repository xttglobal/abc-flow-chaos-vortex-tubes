/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep12
import ABCFlow.M0QuadraticTrace.Step13

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-3927463 : ℚ) / 1152921504606846976, (3927463 : ℚ) / 1152921504606846976⟩, ⟨(-1365559 : ℚ) / 576460752303423488, (2731117 : ℚ) / 1152921504606846976⟩, ⟨(-85719 : ℚ) / 72057594037927936, (1371503 : ℚ) / 1152921504606846976⟩], ![⟨(-539945955 : ℚ) / 576460752303423488, (1079891905 : ℚ) / 1152921504606846976⟩, ⟨(-752373861 : ℚ) / 1152921504606846976, (376186931 : ℚ) / 576460752303423488⟩, ⟨(-378171691 : ℚ) / 1152921504606846976, (47271461 : ℚ) / 144115188075855872⟩]]

def state14 : QuadraticTangentState := ⟨M0QuadraticTrace.state14, box14⟩

def step13 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(-421229594163 : ℚ) / 576460752303423488, (-165608787883 : ℚ) / 288230376151711744⟩, ⟨(170458083355 : ℚ) / 288230376151711744, (810351824691 : ℚ) / 1152921504606846976⟩, ⟨(-673587602367 : ℚ) / 576460752303423488, (-1269634634857 : ℚ) / 1152921504606846976⟩], ![⟨(170821520473863 : ℚ) / 1152921504606846976, (192975078340553 : ℚ) / 1152921504606846976⟩, ⟨(159546535256289 : ℚ) / 576460752303423488, (86765232979993 : ℚ) / 288230376151711744⟩, ⟨(9325606334981 : ℚ) / 36028797018963968, (20463529538805 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts M0QuadraticTrace.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
