/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState67
import ABCFlow.Leg7Data.Q1TangentState66
import ABCFlow.Leg7Trace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(5019270933493 : ℚ) / 9007199254740992, (704322051500137 : ℚ) / 1152921504606846976⟩, ⟨(-168142283326985 : ℚ) / 288230376151711744, (-308377875143607 : ℚ) / 576460752303423488⟩, ⟨(220993276915843 : ℚ) / 576460752303423488, (253444902369153 : ℚ) / 576460752303423488⟩], ![⟨(1667048062841865 : ℚ) / 576460752303423488, (3702402934103167 : ℚ) / 1152921504606846976⟩, ⟨(-3965140728425417 : ℚ) / 1152921504606846976, (-1807623337410613 : ℚ) / 576460752303423488⟩, ⟨(2711717290227213 : ℚ) / 1152921504606846976, (760865669700949 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg7Trace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
