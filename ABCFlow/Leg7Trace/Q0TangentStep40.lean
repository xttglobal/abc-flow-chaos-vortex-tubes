/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState41
import ABCFlow.Leg7Data.Q0TangentState40
import ABCFlow.Leg7Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(36451864690771 : ℚ) / 1152921504606846976, (10607857658995 : ℚ) / 288230376151711744⟩, ⟨(-24133323831123 : ℚ) / 1152921504606846976, (-9963861370749 : ℚ) / 576460752303423488⟩, ⟨(24767668327475 : ℚ) / 1152921504606846976, (28760287706777 : ℚ) / 1152921504606846976⟩], ![⟨(83038365360931 : ℚ) / 576460752303423488, (198380903101241 : ℚ) / 1152921504606846976⟩, ⟨(-887192336745981 : ℚ) / 1152921504606846976, (-881844674810987 : ℚ) / 1152921504606846976⟩, ⟨(-317066448571133 : ℚ) / 576460752303423488, (-591656757579545 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg7Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
