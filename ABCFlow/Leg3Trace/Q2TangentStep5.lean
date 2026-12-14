/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState6
import ABCFlow.Leg3Data.Q2TangentState5
import ABCFlow.Leg3Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-266603741287 : ℚ) / 576460752303423488, (-218856250997 : ℚ) / 576460752303423488⟩, ⟨(-1737904953777 : ℚ) / 1152921504606846976, (-1691060623311 : ℚ) / 1152921504606846976⟩, ⟨(426985826739 : ℚ) / 576460752303423488, (493563030913 : ℚ) / 576460752303423488⟩], ![⟨(-182506051201617 : ℚ) / 576460752303423488, (-175713189726763 : ℚ) / 576460752303423488⟩, ⟨(-101360736914707 : ℚ) / 1152921504606846976, (-54785614999085 : ℚ) / 1152921504606846976⟩, ⟨(-95606484868591 : ℚ) / 1152921504606846976, (-73916674291745 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg3Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
