/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState128
import ABCFlow.Leg2Data.Q1TangentState127
import ABCFlow.Leg2Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(34916234957079 : ℚ) / 72057594037927936, (286100913306853 : ℚ) / 576460752303423488⟩, ⟨(216339347263939 : ℚ) / 576460752303423488, (444458626856527 : ℚ) / 1152921504606846976⟩, ⟨(-160493631634929 : ℚ) / 288230376151711744, (-627635067920425 : ℚ) / 1152921504606846976⟩], ![⟨(2614241989341269 : ℚ) / 1152921504606846976, (2707689580238469 : ℚ) / 1152921504606846976⟩, ⟨(265616357913299 : ℚ) / 144115188075855872, (275578863267729 : ℚ) / 144115188075855872⟩, ⟨(-1526650057365329 : ℚ) / 576460752303423488, (-2952692032458705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg2Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
