/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState100
import ABCFlow.Leg4Data.Q0TangentState99
import ABCFlow.Leg4Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-248227093971667 : ℚ) / 1152921504606846976, (-237700615199949 : ℚ) / 1152921504606846976⟩, ⟨(-615065556835591 : ℚ) / 576460752303423488, (-1199752292044347 : ℚ) / 1152921504606846976⟩, ⟨(-638367504554223 : ℚ) / 576460752303423488, (-626744754688637 : ℚ) / 576460752303423488⟩], ![⟨(-797782807053015 : ℚ) / 1152921504606846976, (-384573900602655 : ℚ) / 576460752303423488⟩, ⟨(-132273651771879 : ℚ) / 36028797018963968, (-64046509401977 : ℚ) / 18014398509481984⟩, ⟨(-1069800844805541 : ℚ) / 288230376151711744, (-4173634281524643 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg4Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
