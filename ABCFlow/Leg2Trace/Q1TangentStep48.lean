/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState49
import ABCFlow.Leg2Data.Q1TangentState48
import ABCFlow.Leg2Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(30817602948135 : ℚ) / 288230376151711744, (144540386584295 : ℚ) / 1152921504606846976⟩, ⟨(-106485028503415 : ℚ) / 1152921504606846976, (-88692728415159 : ℚ) / 1152921504606846976⟩, ⟨(87875667682279 : ℚ) / 1152921504606846976, (104048378113961 : ℚ) / 1152921504606846976⟩], ![⟨(348227280336215 : ℚ) / 576460752303423488, (205942711423459 : ℚ) / 288230376151711744⟩, ⟨(-1131264781527743 : ℚ) / 1152921504606846976, (-521882487948577 : ℚ) / 576460752303423488⟩, ⟨(36069158558349 : ℚ) / 576460752303423488, (102081612713763 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg2Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
