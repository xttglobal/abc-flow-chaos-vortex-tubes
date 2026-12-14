/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState31
import ABCFlow.M0QuadraticData.TangentState30
import ABCFlow.M0QuadraticTrace.Step30

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step30 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(-8853134382083 : ℚ) / 1152921504606846976, (-481931888161 : ℚ) / 72057594037927936⟩, ⟨(582724804617 : ℚ) / 288230376151711744, (733505859877 : ℚ) / 288230376151711744⟩, ⟨(-3430910400539 : ℚ) / 576460752303423488, (-3058037448337 : ℚ) / 576460752303423488⟩], ![⟨(62598068492715 : ℚ) / 1152921504606846976, (66450283645135 : ℚ) / 1152921504606846976⟩, ⟨(178166904436949 : ℚ) / 288230376151711744, (724352279865369 : ℚ) / 1152921504606846976⟩, ⟨(368609693064545 : ℚ) / 576460752303423488, (755179778000551 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts M0QuadraticTrace.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
