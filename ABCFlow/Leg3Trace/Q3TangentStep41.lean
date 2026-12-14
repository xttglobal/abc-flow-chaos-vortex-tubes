/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState42
import ABCFlow.Leg3Data.Q3TangentState41
import ABCFlow.Leg3Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(19141654755601 : ℚ) / 576460752303423488, (44682958511723 : ℚ) / 1152921504606846976⟩, ⟨(-27128607967473 : ℚ) / 1152921504606846976, (-22434951922351 : ℚ) / 1152921504606846976⟩, ⟨(13087735003679 : ℚ) / 576460752303423488, (15296253535201 : ℚ) / 576460752303423488⟩], ![⟨(210859152082395 : ℚ) / 1152921504606846976, (62804749146027 : ℚ) / 288230376151711744⟩, ⟨(-821986753972315 : ℚ) / 1152921504606846976, (-203026656859751 : ℚ) / 288230376151711744⟩, ⟨(-493028602856105 : ℚ) / 1152921504606846976, (-27554229826561 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg3Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
