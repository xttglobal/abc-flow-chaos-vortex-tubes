/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState18
import ABCFlow.Leg6Data.Q0TangentState17
import ABCFlow.Leg6Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(-9032700759605 : ℚ) / 576460752303423488, (-17899129259667 : ℚ) / 1152921504606846976⟩, ⟨(-2760029694263 : ℚ) / 144115188075855872, (-20701046685625 : ℚ) / 1152921504606846976⟩, ⟨(-1645415514199 : ℚ) / 1152921504606846976, (-851491999919 : ℚ) / 1152921504606846976⟩], ![⟨(-74089774924013 : ℚ) / 576460752303423488, (-65396930530441 : ℚ) / 576460752303423488⟩, ⟨(280760068033087 : ℚ) / 1152921504606846976, (318494687210539 : ℚ) / 1152921504606846976⟩, ⟨(189486200357897 : ℚ) / 576460752303423488, (215474687339037 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg6Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
