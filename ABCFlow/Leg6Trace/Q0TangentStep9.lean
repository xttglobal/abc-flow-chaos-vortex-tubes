/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState10
import ABCFlow.Leg6Data.Q0TangentState9
import ABCFlow.Leg6Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15151854414299 : ℚ) / 1152921504606846976, (-1827992749397 : ℚ) / 144115188075855872⟩, ⟨(-6200184972879 : ℚ) / 576460752303423488, (-5638848421435 : ℚ) / 576460752303423488⟩, ⟨(722779540145 : ℚ) / 576460752303423488, (93150164181 : ℚ) / 72057594037927936⟩], ![⟨(-44573593703347 : ℚ) / 1152921504606846976, (-36540630695483 : ℚ) / 1152921504606846976⟩, ⟨(65052477672933 : ℚ) / 576460752303423488, (139257444825955 : ℚ) / 1152921504606846976⟩, ⟨(16465785816509 : ℚ) / 144115188075855872, (151706315874783 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg6Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
