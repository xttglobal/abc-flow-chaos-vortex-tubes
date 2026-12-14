/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState80
import ABCFlow.Leg6Data.Q3TangentState79
import ABCFlow.Leg6Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(-7128306492541 : ℚ) / 288230376151711744, (-755450746367 : ℚ) / 36028797018963968⟩, ⟨(-63535308339449 : ℚ) / 1152921504606846976, (-60865526009561 : ℚ) / 1152921504606846976⟩, ⟨(-13190498097391 : ℚ) / 576460752303423488, (-9645665522083 : ℚ) / 576460752303423488⟩], ![⟨(-202954950479339 : ℚ) / 1152921504606846976, (-159717773728311 : ℚ) / 1152921504606846976⟩, ⟨(-836572888926243 : ℚ) / 1152921504606846976, (-103063044144741 : ℚ) / 144115188075855872⟩, ⟨(-110208540269807 : ℚ) / 288230376151711744, (-179822605356611 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg6Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
