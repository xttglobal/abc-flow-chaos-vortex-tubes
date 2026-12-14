/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState31
import ABCFlow.Leg8Data.Q2TangentState30
import ABCFlow.Leg8Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(9518079996137 : ℚ) / 1152921504606846976, (10905545047605 : ℚ) / 1152921504606846976⟩, ⟨(-3501969179487 : ℚ) / 1152921504606846976, (-2767493595687 : ℚ) / 1152921504606846976⟩, ⟨(3807771705043 : ℚ) / 576460752303423488, (4252433713377 : ℚ) / 576460752303423488⟩], ![⟨(12691045263971 : ℚ) / 1152921504606846976, (10968784043355 : ℚ) / 576460752303423488⟩, ⟨(-383695218331625 : ℚ) / 576460752303423488, (-750282310889547 : ℚ) / 1152921504606846976⟩, ⟨(-87009700151579 : ℚ) / 144115188075855872, (-342606149744327 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg8Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
