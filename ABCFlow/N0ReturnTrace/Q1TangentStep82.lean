/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState83
import ABCFlow.N0ReturnData.Q1TangentState82
import ABCFlow.N0ReturnTrace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(49243103081421 : ℚ) / 576460752303423488, (28075201366625 : ℚ) / 288230376151711744⟩, ⟨(-75203050771645 : ℚ) / 288230376151711744, (-135743138651055 : ℚ) / 576460752303423488⟩, ⟨(-170099432147577 : ℚ) / 576460752303423488, (-300898081844249 : ℚ) / 1152921504606846976⟩], ![⟨(287589153645039 : ℚ) / 1152921504606846976, (350210252099915 : ℚ) / 1152921504606846976⟩, ⟨(-1211960349412913 : ℚ) / 1152921504606846976, (-558651281693031 : ℚ) / 576460752303423488⟩, ⟨(-522302481794619 : ℚ) / 576460752303423488, (-886076844604009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.N0ReturnTrace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
