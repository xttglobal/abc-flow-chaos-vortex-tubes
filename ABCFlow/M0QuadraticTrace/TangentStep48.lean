/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState49
import ABCFlow.M0QuadraticData.TangentState48
import ABCFlow.M0QuadraticTrace.Step48

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step48 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(-33795197906713 : ℚ) / 288230376151711744, (-114970144544811 : ℚ) / 1152921504606846976⟩, ⟨(79183719396555 : ℚ) / 1152921504606846976, (94900703851919 : ℚ) / 1152921504606846976⟩, ⟨(-103691002282839 : ℚ) / 1152921504606846976, (-21704621278395 : ℚ) / 288230376151711744⟩], ![⟨(623712841554337 : ℚ) / 1152921504606846976, (746600939115033 : ℚ) / 1152921504606846976⟩, ⟨(-128594100122973 : ℚ) / 1152921504606846976, (1788551151255 : ℚ) / 576460752303423488⟩, ⟨(245774567714445 : ℚ) / 288230376151711744, (1064521053627257 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts M0QuadraticTrace.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
