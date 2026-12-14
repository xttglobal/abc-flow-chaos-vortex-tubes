/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState34
import ABCFlow.Leg3Data.Q3TangentState33
import ABCFlow.Leg3Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(2940769156205 : ℚ) / 288230376151711744, (13558493973829 : ℚ) / 1152921504606846976⟩, ⟨(-2789126499343 : ℚ) / 576460752303423488, (-4496276457707 : ℚ) / 1152921504606846976⟩, ⟨(8756215566447 : ℚ) / 1152921504606846976, (4945949337161 : ℚ) / 576460752303423488⟩], ![⟨(20944441452125 : ℚ) / 576460752303423488, (54372337351873 : ℚ) / 1152921504606846976⟩, ⟨(-197480905656169 : ℚ) / 288230376151711744, (-780101358293893 : ℚ) / 1152921504606846976⟩, ⟨(-172549105370725 : ℚ) / 288230376151711744, (-683449131305483 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg3Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
