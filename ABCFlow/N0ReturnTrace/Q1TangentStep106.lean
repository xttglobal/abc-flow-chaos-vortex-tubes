/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState107
import ABCFlow.N0ReturnData.Q1TangentState106
import ABCFlow.N0ReturnTrace.Q1Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-4234595575059 : ℚ) / 72057594037927936, (-40484521641841 : ℚ) / 1152921504606846976⟩, ⟨(-272400802133011 : ℚ) / 576460752303423488, (-116808767237441 : ℚ) / 288230376151711744⟩, ⟨(-300512013635573 : ℚ) / 576460752303423488, (-520698130663109 : ℚ) / 1152921504606846976⟩], ![⟨(-32465635529817 : ℚ) / 288230376151711744, (-28098414864693 : ℚ) / 1152921504606846976⟩, ⟨(-989840269419307 : ℚ) / 576460752303423488, (-211086933081597 : ℚ) / 144115188075855872⟩, ⟨(-2112139603266903 : ℚ) / 1152921504606846976, (-910562048744125 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.N0ReturnTrace.Q1.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
