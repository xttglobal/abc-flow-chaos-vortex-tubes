/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState7
import ABCFlow.Leg3Data.Q2TangentState6
import ABCFlow.Leg3Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-438491991363 : ℚ) / 1152921504606846976, (-315787500053 : ℚ) / 1152921504606846976⟩, ⟨(-1692345138067 : ℚ) / 1152921504606846976, (-803245313317 : ℚ) / 576460752303423488⟩, ⟨(239497072951 : ℚ) / 288230376151711744, (530717714767 : ℚ) / 576460752303423488⟩], ![⟨(-175802184670279 : ℚ) / 576460752303423488, (-333090328351057 : ℚ) / 1152921504606846976⟩, ⟨(-17731108504757 : ℚ) / 144115188075855872, (-98080215551789 : ℚ) / 1152921504606846976⟩, ⟨(-60002843739935 : ℚ) / 576460752303423488, (-47726529755881 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg3Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
