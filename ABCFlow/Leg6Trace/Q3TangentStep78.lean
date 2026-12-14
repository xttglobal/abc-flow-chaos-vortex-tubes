/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState79
import ABCFlow.Leg6Data.Q3TangentState78
import ABCFlow.Leg6Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(-16425951665305 : ℚ) / 576460752303423488, (-13829156420605 : ℚ) / 576460752303423488⟩, ⟨(-8277242989199 : ℚ) / 144115188075855872, (-7829464246739 : ℚ) / 144115188075855872⟩, ⟨(-20043905464135 : ℚ) / 1152921504606846976, (-12204836853931 : ℚ) / 1152921504606846976⟩], ![⟨(-122906599985027 : ℚ) / 576460752303423488, (-195144035437199 : ℚ) / 1152921504606846976⟩, ⟨(-424086987236897 : ℚ) / 576460752303423488, (-826619447341805 : ℚ) / 1152921504606846976⟩, ⟨(-183742311111201 : ℚ) / 576460752303423488, (-278646784266919 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg6Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
