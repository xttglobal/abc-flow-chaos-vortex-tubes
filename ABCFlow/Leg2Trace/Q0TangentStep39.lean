/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState40
import ABCFlow.Leg2Data.Q0TangentState39
import ABCFlow.Leg2Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(15184944694315 : ℚ) / 576460752303423488, (35355616123489 : ℚ) / 1152921504606846976⟩, ⟨(-19969460597801 : ℚ) / 1152921504606846976, (-16455251545969 : ℚ) / 1152921504606846976⟩, ⟨(10430651417003 : ℚ) / 576460752303423488, (12099804879609 : ℚ) / 576460752303423488⟩], ![⟨(150155703606333 : ℚ) / 1152921504606846976, (44976997130431 : ℚ) / 288230376151711744⟩, ⟨(-807446549334041 : ℚ) / 1152921504606846976, (-200731340900351 : ℚ) / 288230376151711744⟩, ⟨(-573007946498449 : ℚ) / 1152921504606846976, (-533782433099663 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg2Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
