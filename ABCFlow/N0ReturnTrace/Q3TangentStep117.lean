/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState118
import ABCFlow.N0ReturnData.Q3TangentState117
import ABCFlow.N0ReturnTrace.Q3Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(140918732317357 : ℚ) / 1152921504606846976, (84378161200685 : ℚ) / 576460752303423488⟩, ⟨(-7210575775181 : ℚ) / 144115188075855872, (-8288837250657 : ℚ) / 576460752303423488⟩, ⟨(-289537619227109 : ℚ) / 1152921504606846976, (-137799366481375 : ℚ) / 576460752303423488⟩], ![⟨(644548732573509 : ℚ) / 1152921504606846976, (385364921516605 : ℚ) / 576460752303423488⟩, ⟨(-129137109009277 : ℚ) / 1152921504606846976, (51332650076889 : ℚ) / 1152921504606846976⟩, ⟨(-591388293971831 : ℚ) / 576460752303423488, (-1093568601874685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.N0ReturnTrace.Q3.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
