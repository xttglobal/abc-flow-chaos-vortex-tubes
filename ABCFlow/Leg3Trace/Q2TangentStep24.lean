/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState25
import ABCFlow.Leg3Data.Q2TangentState24
import ABCFlow.Leg3Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1787330710071 : ℚ) / 576460752303423488, (4054783837427 : ℚ) / 1152921504606846976⟩, ⟨(-634941972571 : ℚ) / 1152921504606846976, (-123102786419 : ℚ) / 288230376151711744⟩, ⟨(3373178680135 : ℚ) / 1152921504606846976, (930285391545 : ℚ) / 288230376151711744⟩], ![⟨(-35603404615107 : ℚ) / 1152921504606846976, (-27159263697577 : ℚ) / 1152921504606846976⟩, ⟨(-646726774704467 : ℚ) / 1152921504606846976, (-620440102200535 : ℚ) / 1152921504606846976⟩, ⟨(-151122358017759 : ℚ) / 288230376151711744, (-580151074400273 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg3Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
