/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState100
import ABCFlow.Leg7Data.Q0TangentState99
import ABCFlow.Leg7Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-142800688642813 : ℚ) / 576460752303423488, (-34272517782137 : ℚ) / 144115188075855872⟩, ⟨(-1352940929006985 : ℚ) / 1152921504606846976, (-644078533224453 : ℚ) / 576460752303423488⟩, ⟨(-176815336620973 : ℚ) / 144115188075855872, (-1356697766991195 : ℚ) / 1152921504606846976⟩], ![⟨(-940942494611843 : ℚ) / 1152921504606846976, (-876396146239897 : ℚ) / 1152921504606846976⟩, ⟨(-2390841704392049 : ℚ) / 576460752303423488, (-565592332550261 : ℚ) / 144115188075855872⟩, ⟨(-4852279876600059 : ℚ) / 1152921504606846976, (-4624091167130407 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg7Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
