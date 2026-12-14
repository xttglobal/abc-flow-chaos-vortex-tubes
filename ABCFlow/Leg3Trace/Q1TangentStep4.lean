/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState5
import ABCFlow.Leg3Data.Q1TangentState4
import ABCFlow.Leg3Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-601521898665 : ℚ) / 1152921504606846976, (-532838398777 : ℚ) / 1152921504606846976⟩, ⟨(-878483611869 : ℚ) / 576460752303423488, (-1725098868331 : ℚ) / 1152921504606846976⟩, ⟨(90266214753 : ℚ) / 144115188075855872, (441781885775 : ℚ) / 576460752303423488⟩], ![⟨(-373561217281777 : ℚ) / 1152921504606846976, (-364952647527921 : ℚ) / 1152921504606846976⟩, ⟨(-57300109653851 : ℚ) / 1152921504606846976, (-9060883603031 : ℚ) / 1152921504606846976⟩, ⟨(-73958692900463 : ℚ) / 1152921504606846976, (-55205930675439 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg3Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
