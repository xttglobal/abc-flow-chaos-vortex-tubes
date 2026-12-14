/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState127
import ABCFlow.Leg2Data.Q3TangentState126
import ABCFlow.Leg2Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(513993705078027 : ℚ) / 1152921504606846976, (284317164435833 : ℚ) / 576460752303423488⟩, ⟨(194692990485507 : ℚ) / 576460752303423488, (220467520939023 : ℚ) / 576460752303423488⟩, ⟨(-638796675680071 : ℚ) / 1152921504606846976, (-292433650783863 : ℚ) / 576460752303423488⟩], ![⟨(1209689622099827 : ℚ) / 576460752303423488, (2707910455127719 : ℚ) / 1152921504606846976⟩, ⟨(241621419855443 : ℚ) / 144115188075855872, (68789500806601 : ℚ) / 36028797018963968⟩, ⟨(-382086223276885 : ℚ) / 144115188075855872, (-2760905432130463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg2Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
