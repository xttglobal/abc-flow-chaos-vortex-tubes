/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState5
import ABCFlow.Leg3Data.Q2TangentState4
import ABCFlow.Leg3Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-150385089911 : ℚ) / 288230376151711744, (-266425425807 : ℚ) / 576460752303423488⟩, ⟨(-219622613979 : ℚ) / 144115188075855872, (-862555115753 : ℚ) / 576460752303423488⟩, ⟨(722084990837 : ℚ) / 1152921504606846976, (110438482635 : ℚ) / 144115188075855872⟩], ![⟨(-373551994344161 : ℚ) / 1152921504606846976, (-364940403040531 : ℚ) / 1152921504606846976⟩, ⟨(-57296898377299 : ℚ) / 1152921504606846976, (-9059359238445 : ℚ) / 1152921504606846976⟩, ⟨(-73994926236859 : ℚ) / 1152921504606846976, (-55236022131235 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg3Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
