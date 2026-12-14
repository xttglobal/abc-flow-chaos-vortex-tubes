/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState119
import ABCFlow.Leg3Data.Q2TangentState118
import ABCFlow.Leg3Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(71493347354757 : ℚ) / 576460752303423488, (170390545571105 : ℚ) / 1152921504606846976⟩, ⟨(-11221237991577 : ℚ) / 576460752303423488, (15329497362845 : ℚ) / 1152921504606846976⟩, ⟨(-269076589534635 : ℚ) / 1152921504606846976, (-251565834590871 : ℚ) / 1152921504606846976⟩], ![⟨(724153412750491 : ℚ) / 1152921504606846976, (108089847701913 : ℚ) / 144115188075855872⟩, ⟨(6465409489517 : ℚ) / 1152921504606846976, (192886912805299 : ℚ) / 1152921504606846976⟩, ⟨(-313016255651811 : ℚ) / 288230376151711744, (-568788583428907 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg3Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
