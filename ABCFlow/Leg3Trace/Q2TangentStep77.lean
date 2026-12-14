/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState78
import ABCFlow.Leg3Data.Q2TangentState77
import ABCFlow.Leg3Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(70449638858115 : ℚ) / 576460752303423488, (77653569788837 : ℚ) / 576460752303423488⟩, ⟨(-187956241733851 : ℚ) / 1152921504606846976, (-184257458276033 : ℚ) / 1152921504606846976⟩, ⟨(-35542937179191 : ℚ) / 288230376151711744, (-112190860627929 : ℚ) / 1152921504606846976⟩], ![⟨(297439115437427 : ℚ) / 576460752303423488, (347292881696813 : ℚ) / 576460752303423488⟩, ⟨(-132153789438377 : ℚ) / 144115188075855872, (-496503564557199 : ℚ) / 576460752303423488⟩, ⟨(-9934182662207 : ℚ) / 36028797018963968, (-161070084070907 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg3Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
