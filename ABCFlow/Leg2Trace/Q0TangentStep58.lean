/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState59
import ABCFlow.Leg2Data.Q0TangentState58
import ABCFlow.Leg2Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(32354146863165 : ℚ) / 72057594037927936, (573281756132723 : ℚ) / 1152921504606846976⟩, ⟨(-255727410387663 : ℚ) / 576460752303423488, (-455667229285145 : ℚ) / 1152921504606846976⟩, ⟨(199345589758383 : ℚ) / 576460752303423488, (443093659200375 : ℚ) / 1152921504606846976⟩], ![⟨(1517355697262365 : ℚ) / 576460752303423488, (3373148376193573 : ℚ) / 1152921504606846976⟩, ⟨(-1720726930103937 : ℚ) / 576460752303423488, (-3106379824623811 : ℚ) / 1152921504606846976⟩, ⟨(1171499100759983 : ℚ) / 576460752303423488, (1331588820074411 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg2Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
