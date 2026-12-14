/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState97
import ABCFlow.Leg2Data.Q2TangentState96
import ABCFlow.Leg2Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-238159291190135 : ℚ) / 1152921504606846976, (-109212040555907 : ℚ) / 576460752303423488⟩, ⟨(-1140368391072439 : ℚ) / 1152921504606846976, (-1094807908864045 : ℚ) / 1152921504606846976⟩, ⟨(-1185348999435385 : ℚ) / 1152921504606846976, (-141819938045109 : ℚ) / 144115188075855872⟩], ![⟨(-875958727986743 : ℚ) / 1152921504606846976, (-811544129850233 : ℚ) / 1152921504606846976⟩, ⟨(-4422014182729103 : ℚ) / 1152921504606846976, (-4226725069189361 : ℚ) / 1152921504606846976⟩, ⟨(-4463510782617829 : ℚ) / 1152921504606846976, (-2120309583162181 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg2Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
