/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState63
import ABCFlow.Leg2Data.Q3TangentState62
import ABCFlow.Leg2Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(158986832949633 : ℚ) / 288230376151711744, (80901609624189 : ℚ) / 144115188075855872⟩, ⟨(-608536648760193 : ℚ) / 1152921504606846976, (-591093849131951 : ℚ) / 1152921504606846976⟩, ⟨(119905453839087 : ℚ) / 288230376151711744, (494596489562665 : ℚ) / 1152921504606846976⟩], ![⟨(3730963622690981 : ℚ) / 1152921504606846976, (3821146138011945 : ℚ) / 1152921504606846976⟩, ⟨(-3994279151469095 : ℚ) / 1152921504606846976, (-3897258269584757 : ℚ) / 1152921504606846976⟩, ⟨(3065678042784621 : ℚ) / 1152921504606846976, (3146619868966777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg2Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
