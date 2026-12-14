/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState92
import ABCFlow.Leg4Data.Q0TangentState91
import ABCFlow.Leg4Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-30575455236927 : ℚ) / 576460752303423488, (-14984330128521 : ℚ) / 576460752303423488⟩, ⟨(-740246880405753 : ℚ) / 1152921504606846976, (-325460090027065 : ℚ) / 576460752303423488⟩, ⟨(-389673560466699 : ℚ) / 576460752303423488, (-1356921563667 : ℚ) / 2251799813685248⟩], ![⟨(-259874329697005 : ℚ) / 1152921504606846976, (-79699071491529 : ℚ) / 576460752303423488⟩, ⟨(-647120578092397 : ℚ) / 288230376151711744, (-2272935183837957 : ℚ) / 1152921504606846976⟩, ⟨(-2557903892213117 : ℚ) / 1152921504606846976, (-1123549923241769 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg4Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
