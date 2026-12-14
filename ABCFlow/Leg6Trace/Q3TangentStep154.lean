/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState155
import ABCFlow.Leg6Data.Q3TangentState154
import ABCFlow.Leg6Trace.Q3Step154

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step154 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step154
  inputBox := box154
  outputBox := box155
  tubeBox := ![![⟨(262692986632781 : ℚ) / 1152921504606846976, (321169189492219 : ℚ) / 1152921504606846976⟩, ⟨(1654699120742277 : ℚ) / 1152921504606846976, (1821685426296435 : ℚ) / 1152921504606846976⟩, ⟨(214717577885755 : ℚ) / 144115188075855872, (941292185249969 : ℚ) / 576460752303423488⟩], ![⟨(-834378199223583 : ℚ) / 1152921504606846976, (-705118075576357 : ℚ) / 1152921504606846976⟩, ⟨(-2309694680369397 : ℚ) / 576460752303423488, (-1037111441800595 : ℚ) / 288230376151711744⟩, ⟨(-4464804584899865 : ℚ) / 1152921504606846976, (-497962560956963 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step154_accepted : step154.check = true := by
  apply step154.check_of_parts ABCFlow.Leg6Trace.Q3.step154_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
