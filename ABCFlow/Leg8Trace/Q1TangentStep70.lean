/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState71
import ABCFlow.Leg8Data.Q1TangentState70
import ABCFlow.Leg8Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(340181905800351 : ℚ) / 1152921504606846976, (391423085865499 : ℚ) / 1152921504606846976⟩, ⟨(-190300588295003 : ℚ) / 576460752303423488, (-20752999452043 : ℚ) / 72057594037927936⟩, ⟨(111385861203203 : ℚ) / 1152921504606846976, (172243067970953 : ℚ) / 1152921504606846976⟩], ![⟨(774044758216691 : ℚ) / 576460752303423488, (229819242597631 : ℚ) / 144115188075855872⟩, ⟨(-525957468327871 : ℚ) / 288230376151711744, (-1810469396310987 : ℚ) / 1152921504606846976⟩, ⟨(486627659566455 : ℚ) / 576460752303423488, (1274793844722525 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg8Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
