/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState26
import ABCFlow.Leg8Data.Q1TangentState25
import ABCFlow.Leg8Trace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4965022246019 : ℚ) / 1152921504606846976, (5638105877207 : ℚ) / 1152921504606846976⟩, ⟨(-504097789223 : ℚ) / 576460752303423488, (-387795307189 : ℚ) / 576460752303423488⟩, ⟨(1139048194369 : ℚ) / 288230376151711744, (5032159155627 : ℚ) / 1152921504606846976⟩], ![⟨(-27217676883293 : ℚ) / 1152921504606846976, (-4783493188013 : ℚ) / 288230376151711744⟩, ⟨(-673555304810405 : ℚ) / 1152921504606846976, (-161973440256211 : ℚ) / 288230376151711744⟩, ⟨(-39280109122507 : ℚ) / 72057594037927936, (-605240891033301 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg8Trace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
