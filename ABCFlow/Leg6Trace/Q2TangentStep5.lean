/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState6
import ABCFlow.Leg6Data.Q2TangentState5
import ABCFlow.Leg6Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-6638160617967 : ℚ) / 576460752303423488, (-12934596228527 : ℚ) / 1152921504606846976⟩, ⟨(-7878592530033 : ℚ) / 1152921504606846976, (-6629786753923 : ℚ) / 1152921504606846976⟩, ⟨(604585625531 : ℚ) / 576460752303423488, (1379262789595 : ℚ) / 1152921504606846976⟩], ![⟨(-8762689183493 : ℚ) / 576460752303423488, (-6358264812757 : ℚ) / 576460752303423488⟩, ⟨(108842788941461 : ℚ) / 1152921504606846976, (112222021274639 : ℚ) / 1152921504606846976⟩, ⟨(66695255204879 : ℚ) / 1152921504606846976, (81323659223325 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg6Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
