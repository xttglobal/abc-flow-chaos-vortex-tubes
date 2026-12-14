/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState60
import ABCFlow.Leg6Data.Q0TangentState59
import ABCFlow.Leg6Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(-75056687296977 : ℚ) / 1152921504606846976, (-62880230119923 : ℚ) / 1152921504606846976⟩, ⟨(-106741971486219 : ℚ) / 1152921504606846976, (-47046990841691 : ℚ) / 576460752303423488⟩, ⟨(37780292412591 : ℚ) / 576460752303423488, (21334016604757 : ℚ) / 288230376151711744⟩], ![⟨(-609424564112229 : ℚ) / 1152921504606846976, (-491488601247455 : ℚ) / 1152921504606846976⟩, ⟨(-258797975228655 : ℚ) / 288230376151711744, (-450479812761197 : ℚ) / 576460752303423488⟩, ⟨(855337900069243 : ℚ) / 1152921504606846976, (29282113458743 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg6Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
