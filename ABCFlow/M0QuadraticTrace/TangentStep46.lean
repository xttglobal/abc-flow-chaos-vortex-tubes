/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState47
import ABCFlow.M0QuadraticData.TangentState46
import ABCFlow.M0QuadraticTrace.Step46

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step46 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(-49133791476091 : ℚ) / 576460752303423488, (-10453189736311 : ℚ) / 144115188075855872⟩, ⟨(55251745151595 : ℚ) / 1152921504606846976, (66384733695899 : ℚ) / 1152921504606846976⟩, ⟨(-36599201507203 : ℚ) / 576460752303423488, (-30713033381877 : ℚ) / 576460752303423488⟩], ![⟨(225677611378469 : ℚ) / 576460752303423488, (134927576457267 : ℚ) / 288230376151711744⟩, ⟨(100296157548573 : ℚ) / 1152921504606846976, (202516361598889 : ℚ) / 1152921504606846976⟩, ⟨(883367752225535 : ℚ) / 1152921504606846976, (465749091227179 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts M0QuadraticTrace.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
