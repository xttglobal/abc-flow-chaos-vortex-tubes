/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState91
import ABCFlow.Leg8Data.Q3TangentState90
import ABCFlow.Leg8Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-95382621034583 : ℚ) / 1152921504606846976, (-58231244049955 : ℚ) / 1152921504606846976⟩, ⟨(-430268885197873 : ℚ) / 576460752303423488, (-759981883349657 : ℚ) / 1152921504606846976⟩, ⟨(-450607896373753 : ℚ) / 576460752303423488, (-805392952300833 : ℚ) / 1152921504606846976⟩], ![⟨(-376381168220741 : ℚ) / 1152921504606846976, (-259489140246291 : ℚ) / 1152921504606846976⟩, ⟨(-2981878231994071 : ℚ) / 1152921504606846976, (-2632071217183043 : ℚ) / 1152921504606846976⟩, ⟨(-2936444434329925 : ℚ) / 1152921504606846976, (-161948546370825 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg8Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
