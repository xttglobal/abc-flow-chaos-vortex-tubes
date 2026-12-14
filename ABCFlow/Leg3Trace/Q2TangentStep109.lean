/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState110
import ABCFlow.Leg3Data.Q2TangentState109
import ABCFlow.Leg3Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-4256561298317 : ℚ) / 1152921504606846976, (3663773219119 : ℚ) / 288230376151711744⟩, ⟨(-332432305522401 : ℚ) / 1152921504606846976, (-35317245798291 : ℚ) / 144115188075855872⟩, ⟨(-384489684081929 : ℚ) / 1152921504606846976, (-84212638446019 : ℚ) / 288230376151711744⟩], ![⟨(11733784637405 : ℚ) / 144115188075855872, (172180092860073 : ℚ) / 1152921504606846976⟩, ⟨(-682624707668095 : ℚ) / 576460752303423488, (-1148983291077207 : ℚ) / 1152921504606846976⟩, ⟨(-772926763070029 : ℚ) / 576460752303423488, (-676316264470497 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg3Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
