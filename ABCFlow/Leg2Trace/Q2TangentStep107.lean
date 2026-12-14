/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState108
import ABCFlow.Leg2Data.Q2TangentState107
import ABCFlow.Leg2Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-10326665642511 : ℚ) / 288230376151711744, (-17873147205103 : ℚ) / 1152921504606846976⟩, ⟨(-447538420955749 : ℚ) / 1152921504606846976, (-11961628310951 : ℚ) / 36028797018963968⟩, ⟨(-15595821310923 : ℚ) / 36028797018963968, (-108249841130435 : ℚ) / 288230376151711744⟩], ![⟨(-46235147932185 : ℚ) / 1152921504606846976, (23495200650139 : ℚ) / 576460752303423488⟩, ⟨(-875521463914375 : ℚ) / 576460752303423488, (-1488174963398581 : ℚ) / 1152921504606846976⟩, ⟨(-1892503719442589 : ℚ) / 1152921504606846976, (-1635848361507365 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg2Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
