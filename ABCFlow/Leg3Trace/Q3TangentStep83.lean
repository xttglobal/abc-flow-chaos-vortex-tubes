/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState84
import ABCFlow.Leg3Data.Q3TangentState83
import ABCFlow.Leg3Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(38129568510489 : ℚ) / 576460752303423488, (89413654581555 : ℚ) / 1152921504606846976⟩, ⟨(-145581764960169 : ℚ) / 576460752303423488, (-260496879213077 : ℚ) / 1152921504606846976⟩, ⟨(-165597468872379 : ℚ) / 576460752303423488, (-293973039676919 : ℚ) / 1152921504606846976⟩], ![⟨(240433188507591 : ℚ) / 1152921504606846976, (152246885536689 : ℚ) / 576460752303423488⟩, ⟨(-653775465618571 : ℚ) / 576460752303423488, (-595260323675623 : ℚ) / 576460752303423488⟩, ⟨(-296262776100057 : ℚ) / 288230376151711744, (-508240098805069 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg3Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
