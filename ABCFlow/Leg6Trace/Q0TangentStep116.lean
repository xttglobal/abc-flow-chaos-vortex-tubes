/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState117
import ABCFlow.Leg6Data.Q0TangentState116
import ABCFlow.Leg6Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(-164091026698891 : ℚ) / 288230376151711744, (-571303704051009 : ℚ) / 1152921504606846976⟩, ⟨(110023558991229 : ℚ) / 288230376151711744, (260936690549319 : ℚ) / 576460752303423488⟩, ⟨(-507167997650685 : ℚ) / 1152921504606846976, (-221659735134485 : ℚ) / 576460752303423488⟩], ![⟨(1246011505223021 : ℚ) / 576460752303423488, (2884933627394071 : ℚ) / 1152921504606846976⟩, ⟨(-3066873165946443 : ℚ) / 1152921504606846976, (-2700539639410135 : ℚ) / 1152921504606846976⟩, ⟨(1675285166124493 : ℚ) / 1152921504606846976, (2051949292065347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg6Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
