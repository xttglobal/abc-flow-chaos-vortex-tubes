/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState42
import ABCFlow.Leg3Data.Q0TangentState41
import ABCFlow.Leg3Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(2395976620795 : ℚ) / 72057594037927936, (22372663245071 : ℚ) / 576460752303423488⟩, ⟨(-27185279864465 : ℚ) / 1152921504606846976, (-2810236566447 : ℚ) / 144115188075855872⟩, ⟨(26216174800075 : ℚ) / 1152921504606846976, (30641943144323 : ℚ) / 1152921504606846976⟩], ![⟨(26169520334307 : ℚ) / 144115188075855872, (249476531391593 : ℚ) / 1152921504606846976⟩, ⟨(-819158172766543 : ℚ) / 1152921504606846976, (-809435726114259 : ℚ) / 1152921504606846976⟩, ⟨(-492036430248793 : ℚ) / 1152921504606846976, (-440026774755069 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg3Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
