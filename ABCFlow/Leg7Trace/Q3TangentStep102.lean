/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState103
import ABCFlow.Leg7Data.Q3TangentState102
import ABCFlow.Leg7Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-117276940696543 : ℚ) / 576460752303423488, (-50392513399151 : ℚ) / 288230376151711744⟩, ⟨(-1124172572461683 : ℚ) / 1152921504606846976, (-1007165608606423 : ℚ) / 1152921504606846976⟩, ⟨(-1199363861877297 : ℚ) / 1152921504606846976, (-540786665252103 : ℚ) / 576460752303423488⟩], ![⟨(-182865688183757 : ℚ) / 288230376151711744, (-298855623767425 : ℚ) / 576460752303423488⟩, ⟨(-2018424557402463 : ℚ) / 576460752303423488, (-449641473596977 : ℚ) / 144115188075855872⟩, ⟨(-4175542574082995 : ℚ) / 1152921504606846976, (-467284046492449 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg7Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
