/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState75
import ABCFlow.Leg3Data.Q3TangentState74
import ABCFlow.Leg3Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(91094712030735 : ℚ) / 576460752303423488, (205451055458145 : ℚ) / 1152921504606846976⟩, ⟨(-105942033611377 : ℚ) / 576460752303423488, (-12109443069381 : ℚ) / 72057594037927936⟩, ⟨(-53683536672455 : ℚ) / 1152921504606846976, (-17737854554659 : ℚ) / 1152921504606846976⟩], ![⟨(438291045720563 : ℚ) / 576460752303423488, (1038479310697095 : ℚ) / 1152921504606846976⟩, ⟨(-5151864567577 : ℚ) / 4503599627370496, (-36494824621957 : ℚ) / 36028797018963968⟩, ⟨(140793243974427 : ℚ) / 1152921504606846976, (343296933417199 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg3Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
