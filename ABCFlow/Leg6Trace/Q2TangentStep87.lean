/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState88
import ABCFlow.Leg6Data.Q2TangentState87
import ABCFlow.Leg6Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(-14725885124667 : ℚ) / 1152921504606846976, (-1811964569069 : ℚ) / 144115188075855872⟩, ⟨(-60433732511335 : ℚ) / 1152921504606846976, (-7497253581963 : ℚ) / 144115188075855872⟩, ⟨(-30990418254129 : ℚ) / 576460752303423488, (-58320515316461 : ℚ) / 1152921504606846976⟩], ![⟨(-10003988508705 : ℚ) / 576460752303423488, (-96483577479 : ℚ) / 18014398509481984⟩, ⟨(-479770012377475 : ℚ) / 576460752303423488, (-935980243060865 : ℚ) / 1152921504606846976⟩, ⟨(-424919995052141 : ℚ) / 576460752303423488, (-404527579002937 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg6Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
