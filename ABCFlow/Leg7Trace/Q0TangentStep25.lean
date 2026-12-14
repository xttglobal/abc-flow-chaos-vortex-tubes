/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState26
import ABCFlow.Leg7Data.Q0TangentState25
import ABCFlow.Leg7Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(1158212951299 : ℚ) / 288230376151711744, (164098462875 : ℚ) / 36028797018963968⟩, ⟨(-230979750451 : ℚ) / 288230376151711744, (-180536919507 : ℚ) / 288230376151711744⟩, ⟨(4237215751945 : ℚ) / 1152921504606846976, (4677463073379 : ℚ) / 1152921504606846976⟩], ![⟨(-27604753388643 : ℚ) / 1152921504606846976, (-19684001767825 : ℚ) / 1152921504606846976⟩, ⟨(-702521524185407 : ℚ) / 1152921504606846976, (-673423562227249 : ℚ) / 1152921504606846976⟩, ⟨(-165388172010933 : ℚ) / 288230376151711744, (-317510586618577 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg7Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
