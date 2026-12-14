/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState100
import ABCFlow.Leg6Data.Q0TangentState99
import ABCFlow.Leg6Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-50330940343449 : ℚ) / 1152921504606846976, (-10870548752727 : ℚ) / 288230376151711744⟩, ⟨(-19778547749551 : ℚ) / 576460752303423488, (-16671382411419 : ℚ) / 576460752303423488⟩, ⟨(-91888468609715 : ℚ) / 1152921504606846976, (-2774418000919 : ℚ) / 36028797018963968⟩], ![⟨(159502261281107 : ℚ) / 1152921504606846976, (47519859351769 : ℚ) / 288230376151711744⟩, ⟨(-1080531210447669 : ℚ) / 1152921504606846976, (-1076327041800885 : ℚ) / 1152921504606846976⟩, ⟨(-855231669134677 : ℚ) / 1152921504606846976, (-812802956953201 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg6Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
