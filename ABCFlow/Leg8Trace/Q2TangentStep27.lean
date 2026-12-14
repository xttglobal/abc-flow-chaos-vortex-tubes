/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState28
import ABCFlow.Leg8Data.Q2TangentState27
import ABCFlow.Leg8Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(1601805142859 : ℚ) / 288230376151711744, (3649757224845 : ℚ) / 576460752303423488⟩, ⟨(-846448259731 : ℚ) / 576460752303423488, (-654032995663 : ℚ) / 576460752303423488⟩, ⟨(695298064943 : ℚ) / 144115188075855872, (6163844853267 : ℚ) / 1152921504606846976⟩], ![⟨(-11573434820683 : ℚ) / 1152921504606846976, (-3691491553185 : ℚ) / 1152921504606846976⟩, ⟨(-358710263298985 : ℚ) / 576460752303423488, (-86806178046759 : ℚ) / 144115188075855872⟩, ⟨(-664690731841245 : ℚ) / 1152921504606846976, (-322620161574215 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg8Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
