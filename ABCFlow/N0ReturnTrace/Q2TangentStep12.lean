/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState13
import ABCFlow.N0ReturnData.Q2TangentState12
import ABCFlow.N0ReturnTrace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(589183044051 : ℚ) / 1152921504606846976, (397776481833 : ℚ) / 576460752303423488⟩, ⟨(-133610296361 : ℚ) / 144115188075855872, (-450846320219 : ℚ) / 576460752303423488⟩, ⟨(733133675899 : ℚ) / 576460752303423488, (385144413389 : ℚ) / 288230376151711744⟩], ![⟨(-210823097566491 : ℚ) / 1152921504606846976, (-185745784104507 : ℚ) / 1152921504606846976⟩, ⟨(-324684110647321 : ℚ) / 1152921504606846976, (-148556120030613 : ℚ) / 576460752303423488⟩, ⟨(-72041925978071 : ℚ) / 288230376151711744, (-259617662738385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.N0ReturnTrace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
