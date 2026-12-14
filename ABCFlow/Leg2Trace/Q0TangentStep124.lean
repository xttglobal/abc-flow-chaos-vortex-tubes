/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState125
import ABCFlow.Leg2Data.Q0TangentState124
import ABCFlow.Leg2Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(386260742983301 : ℚ) / 1152921504606846976, (456128107977265 : ℚ) / 1152921504606846976⟩, ⟨(260581308677699 : ℚ) / 1152921504606846976, (331294224199811 : ℚ) / 1152921504606846976⟩, ⟨(-132642427124779 : ℚ) / 288230376151711744, (-461489709613619 : ℚ) / 1152921504606846976⟩], ![⟨(1801004681239959 : ℚ) / 1152921504606846976, (1075696892998995 : ℚ) / 576460752303423488⟩, ⟨(328664561934141 : ℚ) / 288230376151711744, (1663810135524411 : ℚ) / 1152921504606846976⟩, ⟨(-1248778845704821 : ℚ) / 576460752303423488, (-2133833380489733 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg2Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
