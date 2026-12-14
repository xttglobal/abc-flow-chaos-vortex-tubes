/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState11
import ABCFlow.Leg7Data.Q3TangentState10
import ABCFlow.Leg7Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(43452424393 : ℚ) / 288230376151711744, (47615241569 : ℚ) / 144115188075855872⟩, ⟨(-1443680575083 : ℚ) / 1152921504606846976, (-635046759991 : ℚ) / 576460752303423488⟩, ⟨(1358586965657 : ℚ) / 1152921504606846976, (350784180513 : ℚ) / 288230376151711744⟩], ![⟨(-258397363837989 : ℚ) / 1152921504606846976, (-232402787980999 : ℚ) / 1152921504606846976⟩, ⟨(-268082794237441 : ℚ) / 1152921504606846976, (-29593387357041 : ℚ) / 144115188075855872⟩, ⟨(-120240361711251 : ℚ) / 576460752303423488, (-52862988713357 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg7Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
