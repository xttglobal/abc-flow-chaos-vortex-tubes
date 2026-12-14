/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState10
import ABCFlow.N0ReturnData.Q2TangentState9
import ABCFlow.N0ReturnTrace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-7545909031 : ℚ) / 576460752303423488, (183514518857 : ℚ) / 1152921504606846976⟩, ⟨(-392411653339 : ℚ) / 288230376151711744, (-698533597513 : ℚ) / 576460752303423488⟩, ⟨(1316534084865 : ℚ) / 1152921504606846976, (170487937235 : ℚ) / 144115188075855872⟩], ![⟨(-71682171778909 : ℚ) / 288230376151711744, (-130214320026781 : ℚ) / 576460752303423488⟩, ⟨(-242416159310301 : ℚ) / 1152921504606846976, (-52239556128293 : ℚ) / 288230376151711744⟩, ⟨(-50708406077499 : ℚ) / 288230376151711744, (-87018411390583 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.N0ReturnTrace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
