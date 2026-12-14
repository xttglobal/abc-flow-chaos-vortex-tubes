/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState77
import ABCFlow.Leg4Data.Q2TangentState76
import ABCFlow.Leg4Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(184179436498009 : ℚ) / 1152921504606846976, (206599865432841 : ℚ) / 1152921504606846976⟩, ⟨(-110717518985151 : ℚ) / 576460752303423488, (-25706035601217 : ℚ) / 144115188075855872⟩, ⟨(-5074414384159 : ℚ) / 72057594037927936, (-43813475726141 : ℚ) / 1152921504606846976⟩], ![⟨(374735141159591 : ℚ) / 576460752303423488, (886394806905305 : ℚ) / 1152921504606846976⟩, ⟨(-580123112308897 : ℚ) / 576460752303423488, (-1037144828783847 : ℚ) / 1152921504606846976⟩, ⟨(34229859291597 : ℚ) / 1152921504606846976, (106692540348495 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg4Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
