/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState50
import ABCFlow.Leg2Data.Q0TangentState49
import ABCFlow.Leg2Trace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(72261979468427 : ℚ) / 576460752303423488, (169390334595983 : ℚ) / 1152921504606846976⟩, ⟨(-127660641351697 : ℚ) / 1152921504606846976, (-106475769480405 : ℚ) / 1152921504606846976⟩, ⟨(104032946286519 : ℚ) / 1152921504606846976, (123142260288791 : ℚ) / 1152921504606846976⟩], ![⟨(25619309981837 : ℚ) / 36028797018963968, (968594659134715 : ℚ) / 1152921504606846976⟩, ⟨(-618316993819167 : ℚ) / 576460752303423488, (-1127461242646525 : ℚ) / 1152921504606846976⟩, ⟨(202564725363995 : ℚ) / 1152921504606846976, (176654454023577 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg2Trace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
