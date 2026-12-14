/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState123
import ABCFlow.Leg2Data.Q2TangentState122
import ABCFlow.Leg2Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(284802623599783 : ℚ) / 1152921504606846976, (338245134174957 : ℚ) / 1152921504606846976⟩, ⟨(149214273056837 : ℚ) / 1152921504606846976, (103979274031709 : ℚ) / 576460752303423488⟩, ⟨(-104514352051479 : ℚ) / 288230376151711744, (-366459266860401 : ℚ) / 1152921504606846976⟩], ![⟨(1340392918264353 : ℚ) / 1152921504606846976, (25117258449531 : ℚ) / 18014398509481984⟩, ⟨(200632937572141 : ℚ) / 288230376151711744, (1089649642280789 : ℚ) / 1152921504606846976⟩, ⟨(-1953861722594303 : ℚ) / 1152921504606846976, (-1675890255191413 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg2Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
