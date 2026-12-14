/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState29
import ABCFlow.Leg8Data.Q3TangentState28
import ABCFlow.Leg8Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(7295357937331 : ℚ) / 1152921504606846976, (8326501603041 : ℚ) / 1152921504606846976⟩, ⟨(-2172299792075 : ℚ) / 1152921504606846976, (-1690319097751 : ℚ) / 1152921504606846976⟩, ⟨(6160875443863 : ℚ) / 1152921504606846976, (427620084959 : ℚ) / 72057594037927936⟩], ![⟨(-3707804857675 : ℚ) / 1152921504606846976, (4452692650709 : ℚ) / 1152921504606846976⟩, ⟨(-184173613230003 : ℚ) / 288230376151711744, (-715430958520739 : ℚ) / 1152921504606846976⟩, ⟨(-678841344811181 : ℚ) / 1152921504606846976, (-661842546193365 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg8Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
