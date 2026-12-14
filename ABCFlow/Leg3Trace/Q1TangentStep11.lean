/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState12
import ABCFlow.Leg3Data.Q1TangentState11
import ABCFlow.Leg3Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(332543535617 : ℚ) / 1152921504606846976, (255240752733 : ℚ) / 576460752303423488⟩, ⟨(-266779258269 : ℚ) / 288230376151711744, (-458431695391 : ℚ) / 576460752303423488⟩, ⟨(609729360921 : ℚ) / 576460752303423488, (1270065348009 : ℚ) / 1152921504606846976⟩], ![⟨(-235533303097139 : ℚ) / 1152921504606846976, (-209442673612561 : ℚ) / 1152921504606846976⟩, ⟨(-298045501700127 : ℚ) / 1152921504606846976, (-67300198352825 : ℚ) / 288230376151711744⟩, ⟨(-129999411962747 : ℚ) / 576460752303423488, (-115600135218695 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg3Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
