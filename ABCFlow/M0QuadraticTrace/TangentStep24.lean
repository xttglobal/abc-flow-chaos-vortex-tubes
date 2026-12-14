/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState25
import ABCFlow.M0QuadraticData.TangentState24
import ABCFlow.M0QuadraticTrace.Step24

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step24 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(-1001401021647 : ℚ) / 288230376151711744, (-3525673856913 : ℚ) / 1152921504606846976⟩, ⟨(139678196335 : ℚ) / 288230376151711744, (704004254027 : ℚ) / 1152921504606846976⟩, ⟨(-3607859016541 : ℚ) / 1152921504606846976, (-3260426221407 : ℚ) / 1152921504606846976⟩], ![⟨(63014795512315 : ℚ) / 1152921504606846976, (16901120865849 : ℚ) / 288230376151711744⟩, ⟨(306796442668303 : ℚ) / 576460752303423488, (638973151286437 : ℚ) / 1152921504606846976⟩, ⟨(152162080599051 : ℚ) / 288230376151711744, (79538571361725 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts M0QuadraticTrace.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
