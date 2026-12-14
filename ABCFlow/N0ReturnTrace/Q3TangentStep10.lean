/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState11
import ABCFlow.N0ReturnData.Q3TangentState10
import ABCFlow.N0ReturnTrace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(181609798605 : ℚ) / 1152921504606846976, (385282373729 : ℚ) / 1152921504606846976⟩, ⟨(-700309405773 : ℚ) / 576460752303423488, (-613249913825 : ℚ) / 576460752303423488⟩, ⟨(680587335299 : ℚ) / 576460752303423488, (704197495773 : ℚ) / 576460752303423488⟩], ![⟨(-32607122655509 : ℚ) / 144115188075855872, (-117309134491561 : ℚ) / 576460752303423488⟩, ⟨(-135442609935547 : ℚ) / 576460752303423488, (-240092934652693 : ℚ) / 1152921504606846976⟩, ⟨(-28937661902271 : ℚ) / 144115188075855872, (-50662425124047 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.N0ReturnTrace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
