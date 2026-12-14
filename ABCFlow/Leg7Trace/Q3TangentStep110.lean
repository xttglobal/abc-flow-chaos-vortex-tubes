/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState111
import ABCFlow.Leg7Data.Q3TangentState110
import ABCFlow.Leg7Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-2314752836707 : ℚ) / 576460752303423488, (9949369579833 : ℚ) / 576460752303423488⟩, ⟨(-212777768682077 : ℚ) / 576460752303423488, (-361003179276579 : ℚ) / 1152921504606846976⟩, ⟨(-245297775784217 : ℚ) / 576460752303423488, (-53600095401387 : ℚ) / 144115188075855872⟩], ![⟨(55466660445677 : ℚ) / 576460752303423488, (100456758136387 : ℚ) / 576460752303423488⟩, ⟨(-192368973975031 : ℚ) / 144115188075855872, (-1291601086452755 : ℚ) / 1152921504606846976⟩, ⟨(-1728505198842285 : ℚ) / 1152921504606846976, (-1506127648591723 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg7Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
