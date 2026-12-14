/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState87
import ABCFlow.Leg3Data.Q1TangentState86
import ABCFlow.Leg3Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(13126136730987 : ℚ) / 576460752303423488, (45752087354419 : ℚ) / 1152921504606846976⟩, ⟨(-26373936126455 : ℚ) / 72057594037927936, (-370538281601065 : ℚ) / 1152921504606846976⟩, ⟨(-116888384390899 : ℚ) / 288230376151711744, (-416345308156221 : ℚ) / 1152921504606846976⟩], ![⟨(29185173559701 : ℚ) / 1152921504606846976, (54746805666195 : ℚ) / 576460752303423488⟩, ⟨(-1792898904539571 : ℚ) / 1152921504606846976, (-792982420938939 : ℚ) / 576460752303423488⟩, ⟨(-436976257592413 : ℚ) / 288230376151711744, (-762447755443555 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg3Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
