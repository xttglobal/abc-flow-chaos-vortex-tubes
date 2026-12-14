/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState52
import ABCFlow.Leg8Data.Q0TangentState51
import ABCFlow.Leg8Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(56260339033883 : ℚ) / 288230376151711744, (65780412716489 : ℚ) / 288230376151711744⟩, ⟨(-103259126574211 : ℚ) / 576460752303423488, (-172937833219995 : ℚ) / 1152921504606846976⟩, ⟨(164944850951341 : ℚ) / 1152921504606846976, (97352880494241 : ℚ) / 576460752303423488⟩], ![⟨(1130854929806993 : ℚ) / 1152921504606846976, (20802996216027 : ℚ) / 18014398509481984⟩, ⟨(-1528308194416275 : ℚ) / 1152921504606846976, (-1365930880991675 : ℚ) / 1152921504606846976⟩, ⟨(7974397795325 : ℚ) / 18014398509481984, (706283511016773 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg8Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
