/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState141
import ABCFlow.Leg6Data.Q0TangentState140
import ABCFlow.Leg6Trace.Q0Step140

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step140 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step140
  inputBox := box140
  outputBox := box141
  tubeBox := ![![⟨(-234408111803207 : ℚ) / 1152921504606846976, (-213623281166523 : ℚ) / 1152921504606846976⟩, ⟨(175791905543417 : ℚ) / 576460752303423488, (188817362097703 : ℚ) / 576460752303423488⟩, ⟨(348530673381443 : ℚ) / 1152921504606846976, (1578791304775 : ℚ) / 4503599627370496⟩], ![⟨(213893415623591 : ℚ) / 576460752303423488, (33075099557711 : ℚ) / 72057594037927936⟩, ⟨(-1245214887562517 : ℚ) / 1152921504606846976, (-75323229268241 : ℚ) / 72057594037927936⟩, ⟨(-317847883339187 : ℚ) / 576460752303423488, (-454102278343443 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step140_accepted : step140.check = true := by
  apply step140.check_of_parts ABCFlow.Leg6Trace.Q0.step140_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
