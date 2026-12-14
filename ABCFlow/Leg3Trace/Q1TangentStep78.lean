/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState79
import ABCFlow.Leg3Data.Q1TangentState78
import ABCFlow.Leg3Trace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(15876618035 : ℚ) / 140737488355328, (142707602585911 : ℚ) / 1152921504606846976⟩, ⟨(-96198619915057 : ℚ) / 576460752303423488, (-186323826630759 : ℚ) / 1152921504606846976⟩, ⟨(-85270811168403 : ℚ) / 576460752303423488, (-141390817018651 : ℚ) / 1152921504606846976⟩], ![⟨(523179666227575 : ℚ) / 1152921504606846976, (152278524934851 : ℚ) / 288230376151711744⟩, ⟨(-1019581206540723 : ℚ) / 1152921504606846976, (-30632565999693 : ℚ) / 36028797018963968⟩, ⟨(-454145596746865 : ℚ) / 1152921504606846976, (-305649667442961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg3Trace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
