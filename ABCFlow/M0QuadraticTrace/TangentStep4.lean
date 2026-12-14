/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep3
import ABCFlow.M0QuadraticTrace.Step4

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-534985 : ℚ) / 1152921504606846976, (267493 : ℚ) / 576460752303423488⟩, ⟨(-418363 : ℚ) / 1152921504606846976, (418363 : ℚ) / 1152921504606846976⟩, ⟨(-220543 : ℚ) / 576460752303423488, (441085 : ℚ) / 1152921504606846976⟩], ![⟨(-143049797 : ℚ) / 1152921504606846976, (143049797 : ℚ) / 1152921504606846976⟩, ⟨(-112406737 : ℚ) / 1152921504606846976, (56203369 : ℚ) / 576460752303423488⟩, ⟨(-59307655 : ℚ) / 576460752303423488, (118615309 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨M0QuadraticTrace.state5, box5⟩

def step4 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(555261571523 : ℚ) / 1152921504606846976, (312327951645 : ℚ) / 576460752303423488⟩, ⟨(421297559219 : ℚ) / 288230376151711744, (1721176145343 : ℚ) / 1152921504606846976⟩, ⟨(-852236159603 : ℚ) / 1152921504606846976, (-348437436559 : ℚ) / 576460752303423488⟩], ![⟨(361145469172417 : ℚ) / 1152921504606846976, (46166180453095 : ℚ) / 144115188075855872⟩, ⟨(-3176841294373 : ℚ) / 1152921504606846976, (22428502171387 : ℚ) / 576460752303423488⟩, ⟨(30328237982185 : ℚ) / 576460752303423488, (10066071462571 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts M0QuadraticTrace.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
