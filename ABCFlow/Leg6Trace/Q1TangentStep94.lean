/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState95
import ABCFlow.Leg6Data.Q1TangentState94
import ABCFlow.Leg6Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-12826893836669 : ℚ) / 576460752303423488, (-11373345980755 : ℚ) / 576460752303423488⟩, ⟨(-56977274542537 : ℚ) / 1152921504606846976, (-27380666620345 : ℚ) / 576460752303423488⟩, ⟨(-79722758680859 : ℚ) / 1152921504606846976, (-77457041268439 : ℚ) / 1152921504606846976⟩], ![⟨(63831302883129 : ℚ) / 1152921504606846976, (9891491593805 : ℚ) / 144115188075855872⟩, ⟨(-1068145077664809 : ℚ) / 1152921504606846976, (-527643786628119 : ℚ) / 576460752303423488⟩, ⟨(-473806593280681 : ℚ) / 576460752303423488, (-58845508034873 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg6Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
