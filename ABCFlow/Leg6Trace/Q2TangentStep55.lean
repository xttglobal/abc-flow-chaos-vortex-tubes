/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState56
import ABCFlow.Leg6Data.Q2TangentState55
import ABCFlow.Leg6Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(-33194154375845 : ℚ) / 1152921504606846976, (-25537179638913 : ℚ) / 1152921504606846976⟩, ⟨(-31488255950669 : ℚ) / 576460752303423488, (-13748068582823 : ℚ) / 288230376151711744⟩, ⟨(44379477137329 : ℚ) / 1152921504606846976, (50907995414989 : ℚ) / 1152921504606846976⟩], ![⟨(-209642570429227 : ℚ) / 1152921504606846976, (-4244635365571 : ℚ) / 36028797018963968⟩, ⟨(-567686807681453 : ℚ) / 1152921504606846976, (-238249675381911 : ℚ) / 576460752303423488⟩, ⟨(610559142754525 : ℚ) / 1152921504606846976, (330032067478395 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg6Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
