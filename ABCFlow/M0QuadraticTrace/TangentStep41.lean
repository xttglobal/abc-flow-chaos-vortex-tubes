/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState42
import ABCFlow.M0QuadraticData.TangentState41
import ABCFlow.M0QuadraticTrace.Step41

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step41 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(-44710234430277 : ℚ) / 1152921504606846976, (-9555653004947 : ℚ) / 288230376151711744⟩, ⟨(5505405232417 : ℚ) / 288230376151711744, (6655338321111 : ℚ) / 288230376151711744⟩, ⟨(-31587845339525 : ℚ) / 1152921504606846976, (-3356936416443 : ℚ) / 144115188075855872⟩], ![⟨(206432515876953 : ℚ) / 1152921504606846976, (122210079568689 : ℚ) / 576460752303423488⟩, ⟨(118163303427245 : ℚ) / 288230376151711744, (32979288725915 : ℚ) / 72057594037927936⟩, ⟨(797010628217235 : ℚ) / 1152921504606846976, (200994067753161 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts M0QuadraticTrace.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
