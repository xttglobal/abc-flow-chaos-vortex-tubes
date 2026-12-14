/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState14
import ABCFlow.Leg3Data.Q2TangentState13
import ABCFlow.Leg3Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(344414182713 : ℚ) / 576460752303423488, (434937702713 : ℚ) / 576460752303423488⟩, ⟨(-793464260389 : ℚ) / 1152921504606846976, (-329354388291 : ℚ) / 576460752303423488⟩, ⟨(166707864665 : ℚ) / 144115188075855872, (353593025501 : ℚ) / 288230376151711744⟩], ![⟨(-187626473419851 : ℚ) / 1152921504606846976, (-82075980125031 : ℚ) / 576460752303423488⟩, ⟨(-87751096422195 : ℚ) / 288230376151711744, (-324123499048167 : ℚ) / 1152921504606846976⟩, ⟨(-158037990857545 : ℚ) / 576460752303423488, (-143926408298107 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg3Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
