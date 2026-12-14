/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep11
import ABCFlow.M0QuadraticTrace.Step12

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-818569 : ℚ) / 288230376151711744, (818569 : ℚ) / 288230376151711744⟩, ⟨(-2321231 : ℚ) / 1152921504606846976, (1160615 : ℚ) / 576460752303423488⟩, ⟨(-340547 : ℚ) / 288230376151711744, (1362187 : ℚ) / 1152921504606846976⟩], ![⟨(-450195699 : ℚ) / 576460752303423488, (450195697 : ℚ) / 576460752303423488⟩, ⟨(-79985987 : ℚ) / 144115188075855872, (319943949 : ℚ) / 576460752303423488⟩, ⟨(-376238595 : ℚ) / 1152921504606846976, (376238591 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨M0QuadraticTrace.state13, box13⟩

def step12 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(-662670793463 : ℚ) / 1152921504606846976, (-242445738855 : ℚ) / 576460752303423488⟩, ⟨(399010434231 : ℚ) / 576460752303423488, (936230586777 : ℚ) / 1152921504606846976⟩, ⟨(-79405305783 : ℚ) / 72057594037927936, (-1209193262745 : ℚ) / 1152921504606846976⟩], ![⟨(191031585769967 : ℚ) / 1152921504606846976, (107402301870249 : ℚ) / 576460752303423488⟩, ⟨(72751107882329 : ℚ) / 288230376151711744, (2497897855105 : ℚ) / 9007199254740992⟩, ⟨(269649446023373 : ℚ) / 1152921504606846976, (74711091863567 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts M0QuadraticTrace.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
