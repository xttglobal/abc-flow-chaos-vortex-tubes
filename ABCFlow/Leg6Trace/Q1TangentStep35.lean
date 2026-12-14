/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState36
import ABCFlow.Leg6Data.Q1TangentState35
import ABCFlow.Leg6Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14140382449977 : ℚ) / 1152921504606846976, (7752511890323 : ℚ) / 576460752303423488⟩, ⟨(-35351783766831 : ℚ) / 1152921504606846976, (-32995214816687 : ℚ) / 1152921504606846976⟩, ⟨(-9726879292843 : ℚ) / 1152921504606846976, (-3403633954405 : ℚ) / 576460752303423488⟩], ![⟨(-30905246126867 : ℚ) / 576460752303423488, (-5575947696049 : ℚ) / 576460752303423488⟩, ⟨(726372356461085 : ℚ) / 1152921504606846976, (830602577304673 : ℚ) / 1152921504606846976⟩, ⟨(498222103518621 : ℚ) / 576460752303423488, (542909998127457 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg6Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
