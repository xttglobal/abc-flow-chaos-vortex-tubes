/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState86
import ABCFlow.Leg7Data.Q3TangentState85
import ABCFlow.Leg7Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(78309014675379 : ℚ) / 1152921504606846976, (24498665852125 : ℚ) / 288230376151711744⟩, ⟨(-106599688334423 : ℚ) / 288230376151711744, (-378014280372403 : ℚ) / 1152921504606846976⟩, ⟨(-482400584788973 : ℚ) / 1152921504606846976, (-428850582629909 : ℚ) / 1152921504606846976⟩], ![⟨(189579643167329 : ℚ) / 1152921504606846976, (134179377958197 : ℚ) / 576460752303423488⟩, ⟨(-820269331244567 : ℚ) / 576460752303423488, (-736145723217657 : ℚ) / 576460752303423488⟩, ⟨(-1542528978763393 : ℚ) / 1152921504606846976, (-83261116192241 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg7Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
