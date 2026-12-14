/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState5
import ABCFlow.Leg8Data.Q2TangentState4
import ABCFlow.Leg8Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-739953715947 : ℚ) / 1152921504606846976, (-327752303287 : ℚ) / 576460752303423488⟩, ⟨(-2157975791073 : ℚ) / 1152921504606846976, (-2118677520073 : ℚ) / 1152921504606846976⟩, ⟨(442965017193 : ℚ) / 576460752303423488, (1083958946755 : ℚ) / 1152921504606846976⟩], ![⟨(-186679725255147 : ℚ) / 576460752303423488, (-45589818710731 : ℚ) / 144115188075855872⟩, ⟨(-28519155642191 : ℚ) / 576460752303423488, (-8826372259549 : ℚ) / 1152921504606846976⟩, ⟨(-74555935746817 : ℚ) / 1152921504606846976, (-13926000546499 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg8Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
