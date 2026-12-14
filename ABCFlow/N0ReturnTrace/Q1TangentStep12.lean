/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState13
import ABCFlow.N0ReturnData.Q1TangentState12
import ABCFlow.N0ReturnTrace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(589205076373 : ℚ) / 1152921504606846976, (795592995309 : ℚ) / 1152921504606846976⟩, ⟨(-1068779792493 : ℚ) / 1152921504606846976, (-901570905613 : ℚ) / 1152921504606846976⟩, ⟨(366611022067 : ℚ) / 288230376151711744, (770388564729 : ℚ) / 576460752303423488⟩], ![⟨(-52711822624233 : ℚ) / 288230376151711744, (-92885356636573 : ℚ) / 576460752303423488⟩, ⟨(-162338057607081 : ℚ) / 576460752303423488, (-297108882216619 : ℚ) / 1152921504606846976⟩, ⟨(-144056925567445 : ℚ) / 576460752303423488, (-129782495112975 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.N0ReturnTrace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
