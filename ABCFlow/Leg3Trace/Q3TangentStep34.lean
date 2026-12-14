/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState35
import ABCFlow.Leg3Data.Q3TangentState34
import ABCFlow.Leg3Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(13552915025861 : ℚ) / 1152921504606846976, (15650305083367 : ℚ) / 1152921504606846976⟩, ⟨(-6879133234493 : ℚ) / 1152921504606846976, (-2786882502157 : ℚ) / 576460752303423488⟩, ⟨(2471998515757 : ℚ) / 288230376151711744, (5609455408721 : ℚ) / 576460752303423488⟩], ![⟨(27071682464103 : ℚ) / 576460752303423488, (68310367880273 : ℚ) / 1152921504606846976⟩, ⟨(-397470802898481 : ℚ) / 576460752303423488, (-787237555191089 : ℚ) / 1152921504606846976⟩, ⟨(-683896952256335 : ℚ) / 1152921504606846976, (-672362952426941 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg3Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
