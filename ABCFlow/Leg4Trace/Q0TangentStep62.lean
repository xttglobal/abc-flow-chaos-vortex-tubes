/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState63
import ABCFlow.Leg4Data.Q0TangentState62
import ABCFlow.Leg4Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(664810145195649 : ℚ) / 1152921504606846976, (697839515392237 : ℚ) / 1152921504606846976⟩, ⟨(-326324876548097 : ℚ) / 576460752303423488, (-307097311983685 : ℚ) / 576460752303423488⟩, ⟨(522657066031061 : ℚ) / 1152921504606846976, (547937336056891 : ℚ) / 1152921504606846976⟩], ![⟨(3582046277294911 : ℚ) / 1152921504606846976, (3768065798078381 : ℚ) / 1152921504606846976⟩, ⟨(-1956389624158407 : ℚ) / 576460752303423488, (-462726658280753 : ℚ) / 144115188075855872⟩, ⟨(2966588051358491 : ℚ) / 1152921504606846976, (3157916399471269 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg4Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
