/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState48
import ABCFlow.Leg2Data.Q3TangentState47
import ABCFlow.Leg2Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(26272117223353 : ℚ) / 288230376151711744, (123221651157931 : ℚ) / 1152921504606846976⟩, ⟨(-22159800480217 : ℚ) / 288230376151711744, (-73748950024203 : ℚ) / 1152921504606846976⟩, ⟨(74208680238029 : ℚ) / 1152921504606846976, (87834917531657 : ℚ) / 1152921504606846976⟩], ![⟨(592407975589895 : ℚ) / 1152921504606846976, (701274654258107 : ℚ) / 1152921504606846976⟩, ⟨(-1048634223167301 : ℚ) / 1152921504606846976, (-489707062645325 : ℚ) / 576460752303423488⟩, ⟨(-42188484933463 : ℚ) / 1152921504606846976, (73638815974221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg2Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
