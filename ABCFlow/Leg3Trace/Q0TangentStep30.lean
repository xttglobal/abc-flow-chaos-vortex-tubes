/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState31
import ABCFlow.Leg3Data.Q0TangentState30
import ABCFlow.Leg3Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(1946501693219 : ℚ) / 288230376151711744, (1115400335889 : ℚ) / 144115188075855872⟩, ⟨(-1440449888329 : ℚ) / 576460752303423488, (-1138180499873 : ℚ) / 576460752303423488⟩, ⟨(6227271576719 : ℚ) / 1152921504606846976, (3478165661983 : ℚ) / 576460752303423488⟩], ![⟨(11772928708213 : ℚ) / 1152921504606846976, (20896322133881 : ℚ) / 1152921504606846976⟩, ⟨(-760805447224721 : ℚ) / 1152921504606846976, (-744277715619019 : ℚ) / 1152921504606846976⟩, ⟨(-690322245503605 : ℚ) / 1152921504606846976, (-679897525285687 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg3Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
