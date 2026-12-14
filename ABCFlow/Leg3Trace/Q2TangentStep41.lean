/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState42
import ABCFlow.Leg3Data.Q2TangentState41
import ABCFlow.Leg3Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(19150375896479 : ℚ) / 576460752303423488, (44703752020071 : ℚ) / 1152921504606846976⟩, ⟨(-27147501428819 : ℚ) / 1152921504606846976, (-22450601040817 : ℚ) / 1152921504606846976⟩, ⟨(13094518137091 : ℚ) / 576460752303423488, (7652245877473 : ℚ) / 288230376151711744⟩], ![⟨(210358329637301 : ℚ) / 1152921504606846976, (250638402574215 : ℚ) / 1152921504606846976⟩, ⟨(-51315211618109 : ℚ) / 72057594037927936, (-811215779444047 : ℚ) / 1152921504606846976⟩, ⟨(-246348391754895 : ℚ) / 576460752303423488, (-440586184092193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg3Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
