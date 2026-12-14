/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState92
import ABCFlow.Leg4Data.Q3TangentState91
import ABCFlow.Leg4Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-60489783841517 : ℚ) / 1152921504606846976, (-3661447286619 : ℚ) / 144115188075855872⟩, ⟨(-369935194176801 : ℚ) / 576460752303423488, (-650499396110843 : ℚ) / 1152921504606846976⟩, ⟨(-779173697408793 : ℚ) / 1152921504606846976, (-694535700266411 : ℚ) / 1152921504606846976⟩], ![⟨(-261168740068367 : ℚ) / 1152921504606846976, (-159016225583665 : ℚ) / 1152921504606846976⟩, ⟨(-2626345518199545 : ℚ) / 1152921504606846976, (-2305926790150631 : ℚ) / 1152921504606846976⟩, ⟨(-1298907104163077 : ℚ) / 576460752303423488, (-2282346652298811 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg4Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
