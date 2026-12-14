/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState111
import ABCFlow.Leg6Data.Q0TangentState110
import ABCFlow.Leg6Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-271148429325183 : ℚ) / 1152921504606846976, (-230976527866729 : ℚ) / 1152921504606846976⟩, ⟨(126910326697671 : ℚ) / 1152921504606846976, (162704879342897 : ℚ) / 1152921504606846976⟩, ⟨(-28175978910627 : ℚ) / 144115188075855872, (-197868407960367 : ℚ) / 1152921504606846976⟩], ![⟨(487656560345421 : ℚ) / 576460752303423488, (1157350364479151 : ℚ) / 1152921504606846976⟩, ⟨(-1567844524201063 : ℚ) / 1152921504606846976, (-44857658874639 : ℚ) / 36028797018963968⟩, ⟨(9231028231647 : ℚ) / 72057594037927936, (339560795555585 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg6Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
