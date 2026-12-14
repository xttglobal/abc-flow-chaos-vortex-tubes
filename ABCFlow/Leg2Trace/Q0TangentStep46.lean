/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState47
import ABCFlow.Leg2Data.Q0TangentState46
import ABCFlow.Leg2Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(22459373451767 : ℚ) / 288230376151711744, (105307833088725 : ℚ) / 1152921504606846976⟩, ⟨(-9244862100355 : ℚ) / 144115188075855872, (-30739727204423 : ℚ) / 576460752303423488⟩, ⟨(15727913644811 : ℚ) / 288230376151711744, (37197783866509 : ℚ) / 576460752303423488⟩], ![⟨(498272397168693 : ℚ) / 1152921504606846976, (295157483470437 : ℚ) / 576460752303423488⟩, ⟨(-488529347580099 : ℚ) / 576460752303423488, (-115469395337833 : ℚ) / 144115188075855872⟩, ⟨(-143269670646089 : ℚ) / 1152921504606846976, (-5281746260357 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg2Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
