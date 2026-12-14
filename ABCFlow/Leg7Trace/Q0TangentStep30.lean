/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState31
import ABCFlow.Leg7Data.Q0TangentState30
import ABCFlow.Leg7Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(8798060758097 : ℚ) / 1152921504606846976, (1257627903763 : ℚ) / 144115188075855872⟩, ⟨(-1555008598713 : ℚ) / 576460752303423488, (-1232189273969 : ℚ) / 576460752303423488⟩, ⟨(3525202034925 : ℚ) / 576460752303423488, (7860411747625 : ℚ) / 1152921504606846976⟩], ![⟨(5383885956217 : ℚ) / 576460752303423488, (9774810009251 : ℚ) / 576460752303423488⟩, ⟨(-815852155884189 : ℚ) / 1152921504606846976, (-397336575064645 : ℚ) / 576460752303423488⟩, ⟨(-749979474006419 : ℚ) / 1152921504606846976, (-734684984503091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg7Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
