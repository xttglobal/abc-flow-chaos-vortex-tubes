/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState150
import ABCFlow.Leg6Data.Q1TangentState149
import ABCFlow.Leg6Trace.Q1Step149

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step149 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step149
  inputBox := box149
  outputBox := box150
  tubeBox := ![![⟨(4428223110299 : ℚ) / 1152921504606846976, (26669403837875 : ℚ) / 576460752303423488⟩, ⟨(936911105791529 : ℚ) / 1152921504606846976, (1073646367049391 : ℚ) / 1152921504606846976⟩, ⟨(1025528178265895 : ℚ) / 1152921504606846976, (72234495104635 : ℚ) / 72057594037927936⟩], ![⟨(-144177606807809 : ℚ) / 576460752303423488, (-87534345098779 : ℚ) / 576460752303423488⟩, ⟨(-2795035730635927 : ℚ) / 1152921504606846976, (-303555159165929 : ℚ) / 144115188075855872⟩, ⟨(-2617729859697953 : ℚ) / 1152921504606846976, (-2246699781490829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step149_accepted : step149.check = true := by
  apply step149.check_of_parts ABCFlow.Leg6Trace.Q1.step149_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
