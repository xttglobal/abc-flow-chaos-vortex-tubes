/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState64
import ABCFlow.Leg7Data.Q3TangentState63
import ABCFlow.Leg7Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(388423342873879 : ℚ) / 576460752303423488, (793128210943219 : ℚ) / 1152921504606846976⟩, ⟨(-745506814864571 : ℚ) / 1152921504606846976, (-360609163604135 : ℚ) / 576460752303423488⟩, ⟨(588686125868313 : ℚ) / 1152921504606846976, (604720399345431 : ℚ) / 1152921504606846976⟩], ![⟨(4161733443430909 : ℚ) / 1152921504606846976, (4250767598703295 : ℚ) / 1152921504606846976⟩, ⟨(-4450695279161119 : ℚ) / 1152921504606846976, (-4324201012736523 : ℚ) / 1152921504606846976⟩, ⟨(424964187224097 : ℚ) / 144115188075855872, (3506047022805651 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg7Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
