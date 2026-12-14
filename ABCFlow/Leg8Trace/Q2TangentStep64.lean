/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState65
import ABCFlow.Leg8Data.Q2TangentState64
import ABCFlow.Leg8Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(660660714510225 : ℚ) / 1152921504606846976, (177257904766655 : ℚ) / 288230376151711744⟩, ⟨(-167948366764251 : ℚ) / 288230376151711744, (-315216129954371 : ℚ) / 576460752303423488⟩, ⟨(59306989336107 : ℚ) / 144115188075855872, (262627095376545 : ℚ) / 576460752303423488⟩], ![⟨(3345603650105097 : ℚ) / 1152921504606846976, (1813591462984679 : ℚ) / 576460752303423488⟩, ⟨(-3843096002448365 : ℚ) / 1152921504606846976, (-3586739121128631 : ℚ) / 1152921504606846976⟩, ⟨(2752348802985615 : ℚ) / 1152921504606846976, (2994943122392533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg8Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
