/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState118
import ABCFlow.N0ReturnData.Q1TangentState117
import ABCFlow.N0ReturnTrace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(141100329069773 : ℚ) / 1152921504606846976, (168923203777979 : ℚ) / 1152921504606846976⟩, ⟨(-56876225811727 : ℚ) / 1152921504606846976, (-15839672391791 : ℚ) / 1152921504606846976⟩, ⟨(-289271084642455 : ℚ) / 1152921504606846976, (-275261100568607 : ℚ) / 1152921504606846976⟩], ![⟨(320606868913463 : ℚ) / 576460752303423488, (95817355485063 : ℚ) / 144115188075855872⟩, ⟨(-124168748585777 : ℚ) / 1152921504606846976, (27408146629767 : ℚ) / 576460752303423488⟩, ⟨(-1173945595726287 : ℚ) / 1152921504606846976, (-542447885649363 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.N0ReturnTrace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
