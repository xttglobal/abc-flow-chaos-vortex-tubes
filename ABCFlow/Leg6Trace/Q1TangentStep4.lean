/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState5
import ABCFlow.Leg6Data.Q1TangentState4
import ABCFlow.Leg6Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-12936493636617 : ℚ) / 1152921504606846976, (-12665727052701 : ℚ) / 1152921504606846976⟩, ⟨(-3340680692761 : ℚ) / 576460752303423488, (-5376639192445 : ℚ) / 1152921504606846976⟩, ⟨(1039242953837 : ℚ) / 1152921504606846976, (1251947247319 : ℚ) / 1152921504606846976⟩], ![⟨(-12717799327055 : ℚ) / 1152921504606846976, (-8622306592199 : ℚ) / 1152921504606846976⟩, ⟨(106495968724183 : ℚ) / 1152921504606846976, (108845175604639 : ℚ) / 1152921504606846976⟩, ⟨(6591142247439 : ℚ) / 144115188075855872, (66695767984399 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg6Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
