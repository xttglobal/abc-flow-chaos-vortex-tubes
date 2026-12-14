/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState83
import ABCFlow.N0ReturnData.Q2TangentState82
import ABCFlow.N0ReturnTrace.Q2Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(49346621667089 : ℚ) / 576460752303423488, (112511153607981 : ℚ) / 1152921504606846976⟩, ⟨(-300809517950735 : ℚ) / 1152921504606846976, (-16969378957921 : ℚ) / 72057594037927936⟩, ⟨(-170074850057811 : ℚ) / 576460752303423488, (-300838048121135 : ℚ) / 1152921504606846976⟩], ![⟨(289739855839275 : ℚ) / 1152921504606846976, (176308065498989 : ℚ) / 576460752303423488⟩, ⟨(-1216498804529337 : ℚ) / 1152921504606846976, (-280384780131025 : ℚ) / 288230376151711744⟩, ⟨(-1049065095298075 : ℚ) / 1152921504606846976, (-444952383333589 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.N0ReturnTrace.Q2.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
