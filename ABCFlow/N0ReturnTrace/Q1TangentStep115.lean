/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState116
import ABCFlow.N0ReturnData.Q1TangentState115
import ABCFlow.N0ReturnTrace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(101209993848419 : ℚ) / 1152921504606846976, (30770619179931 : ℚ) / 288230376151711744⟩, ⟨(-127271379112605 : ℚ) / 1152921504606846976, (-44446520628497 : ℚ) / 576460752303423488⟩, ⟨(-139997963554757 : ℚ) / 576460752303423488, (-268841486528481 : ℚ) / 1152921504606846976⟩], ![⟨(482210577769481 : ℚ) / 1152921504606846976, (577140806857953 : ℚ) / 1152921504606846976⟩, ⟨(-412724547839097 : ℚ) / 1152921504606846976, (-31094566931499 : ℚ) / 144115188075855872⟩, ⟨(-1073338453671855 : ℚ) / 1152921504606846976, (-519966094928073 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.N0ReturnTrace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
