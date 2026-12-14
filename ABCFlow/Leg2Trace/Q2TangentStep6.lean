/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState7
import ABCFlow.Leg2Data.Q2TangentState6
import ABCFlow.Leg2Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-470676742169 : ℚ) / 1152921504606846976, (-338893700503 : ℚ) / 1152921504606846976⟩, ⟨(-908955768393 : ℚ) / 576460752303423488, (-862817180711 : ℚ) / 576460752303423488⟩, ⟨(514643137085 : ℚ) / 576460752303423488, (1140449541985 : ℚ) / 1152921504606846976⟩], ![⟨(-43954539947949 : ℚ) / 144115188075855872, (-333113536264553 : ℚ) / 1152921504606846976⟩, ⟨(-70984361583509 : ℚ) / 576460752303423488, (-98203947067767 : ℚ) / 1152921504606846976⟩, ⟨(-119922630439211 : ℚ) / 1152921504606846976, (-95376305113805 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg2Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
