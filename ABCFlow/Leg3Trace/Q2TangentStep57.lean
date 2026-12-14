/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState58
import ABCFlow.Leg3Data.Q2TangentState57
import ABCFlow.Leg3Trace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(436355622674727 : ℚ) / 1152921504606846976, (488999247374311 : ℚ) / 1152921504606846976⟩, ⟨(-429470914242239 : ℚ) / 1152921504606846976, (-94205286089765 : ℚ) / 288230376151711744⟩, ⟨(335434413850339 : ℚ) / 1152921504606846976, (94409175263001 : ℚ) / 288230376151711744⟩], ![⟨(2706823288198119 : ℚ) / 1152921504606846976, (3046090683030259 : ℚ) / 1152921504606846976⟩, ⟨(-777112880910403 : ℚ) / 288230376151711744, (-1387211599947041 : ℚ) / 576460752303423488⟩, ⟨(507659373438221 : ℚ) / 288230376151711744, (2350745313622325 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg3Trace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
