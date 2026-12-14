/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState21
import ABCFlow.M0QuadraticTrace.TangentStep19
import ABCFlow.M0QuadraticTrace.Step20

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step20 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(-605107528133 : ℚ) / 288230376151711744, (-266253154195 : ℚ) / 144115188075855872⟩, ⟨(42226248895 : ℚ) / 144115188075855872, (350595583403 : ℚ) / 1152921504606846976⟩, ⟨(-1216416631947 : ℚ) / 576460752303423488, (-1105109099597 : ℚ) / 576460752303423488⟩], ![⟨(82330852544261 : ℚ) / 1152921504606846976, (22944786078533 : ℚ) / 288230376151711744⟩, ⟨(511204744845697 : ℚ) / 1152921504606846976, (134788255528577 : ℚ) / 288230376151711744⟩, ⟨(124559698057725 : ℚ) / 288230376151711744, (131843430575799 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts M0QuadraticTrace.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
