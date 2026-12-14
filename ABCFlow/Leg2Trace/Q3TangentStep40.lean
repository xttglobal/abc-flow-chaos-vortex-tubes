/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState41
import ABCFlow.Leg2Data.Q3TangentState40
import ABCFlow.Leg2Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(35290479583887 : ℚ) / 1152921504606846976, (41138011085879 : ℚ) / 1152921504606846976⟩, ⟨(-24117557590195 : ℚ) / 1152921504606846976, (-9956101600459 : ℚ) / 576460752303423488⟩, ⟨(12074826202113 : ℚ) / 576460752303423488, (14061102849063 : ℚ) / 576460752303423488⟩], ![⟨(180649836651581 : ℚ) / 1152921504606846976, (107841163017711 : ℚ) / 576460752303423488⟩, ⟨(-815987405065897 : ℚ) / 1152921504606846976, (-202257342373115 : ℚ) / 288230376151711744⟩, ⟨(-535368596831255 : ℚ) / 1152921504606846976, (-489607540244881 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg2Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
