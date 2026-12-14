/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState19
import ABCFlow.Leg2Data.Q0TangentState18
import ABCFlow.Leg2Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1793565933795 : ℚ) / 1152921504606846976, (512241178331 : ℚ) / 288230376151711744⟩, ⟨(-372073204759 : ℚ) / 1152921504606846976, (-310823413427 : ℚ) / 1152921504606846976⟩, ⟨(517205876633 : ℚ) / 288230376151711744, (2261626355619 : ℚ) / 1152921504606846976⟩], ![⟨(-98102117579031 : ℚ) / 1152921504606846976, (-83708330206953 : ℚ) / 1152921504606846976⟩, ⟨(-243008308113159 : ℚ) / 576460752303423488, (-57303077405067 : ℚ) / 144115188075855872⟩, ⟨(-452311979698785 : ℚ) / 1152921504606846976, (-53125387426619 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg2Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
