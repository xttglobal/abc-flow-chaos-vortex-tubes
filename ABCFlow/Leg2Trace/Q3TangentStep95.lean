/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState96
import ABCFlow.Leg2Data.Q3TangentState95
import ABCFlow.Leg2Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-227364642845479 : ℚ) / 1152921504606846976, (-100399808068813 : ℚ) / 576460752303423488⟩, ⟨(-281840656049493 : ℚ) / 288230376151711744, (-1057869485777661 : ℚ) / 1152921504606846976⟩, ⟨(-1165703540146985 : ℚ) / 1152921504606846976, (-1093154545419267 : ℚ) / 1152921504606846976⟩], ![⟨(-854995293754025 : ℚ) / 1152921504606846976, (-763937532074573 : ℚ) / 1152921504606846976⟩, ⟨(-4391554513957497 : ℚ) / 1152921504606846976, (-1026175824846659 : ℚ) / 288230376151711744⟩, ⟨(-4401835434289851 : ℚ) / 1152921504606846976, (-4095033548126871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg2Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
