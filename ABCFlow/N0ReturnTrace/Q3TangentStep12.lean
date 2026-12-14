/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState13
import ABCFlow.N0ReturnData.Q3TangentState12
import ABCFlow.N0ReturnTrace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(147290247751 : ℚ) / 288230376151711744, (795512908153 : ℚ) / 1152921504606846976⟩, ⟨(-534492477849 : ℚ) / 576460752303423488, (-225453596169 : ℚ) / 288230376151711744⟩, ⟨(733045297165 : ℚ) / 576460752303423488, (1540378149583 : ℚ) / 1152921504606846976⟩], ![⟨(-105399451829793 : ℚ) / 576460752303423488, (-1450944163797 : ℚ) / 9007199254740992⟩, ⟨(-324692101131259 : ℚ) / 1152921504606846976, (-297115592313357 : ℚ) / 1152921504606846976⟩, ⟨(-72055387797119 : ℚ) / 288230376151711744, (-32458791255409 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.N0ReturnTrace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
