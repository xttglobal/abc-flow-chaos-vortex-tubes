/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState100
import ABCFlow.Leg2Data.Q1TangentState99
import ABCFlow.Leg2Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-226755933154805 : ℚ) / 1152921504606846976, (-104572762643585 : ℚ) / 576460752303423488⟩, ⟨(-1059295022137633 : ℚ) / 1152921504606846976, (-983054289790553 : ℚ) / 1152921504606846976⟩, ⟨(-558184138258643 : ℚ) / 576460752303423488, (-130478156254933 : ℚ) / 144115188075855872⟩], ![⟨(-99914917451845 : ℚ) / 144115188075855872, (-356915881503215 : ℚ) / 576460752303423488⟩, ⟨(-4093398047015491 : ℚ) / 1152921504606846976, (-3780399083370883 : ℚ) / 1152921504606846976⟩, ⟨(-4191374963407941 : ℚ) / 1152921504606846976, (-3896803259054005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg2Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
