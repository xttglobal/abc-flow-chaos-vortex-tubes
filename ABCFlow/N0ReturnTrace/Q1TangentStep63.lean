/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState64
import ABCFlow.N0ReturnData.Q1TangentState63
import ABCFlow.N0ReturnTrace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(651713996729711 : ℚ) / 1152921504606846976, (683469498287573 : ℚ) / 1152921504606846976⟩, ⟨(-642402734858061 : ℚ) / 1152921504606846976, (-618062963357595 : ℚ) / 1152921504606846976⟩, ⟨(240500971648989 : ℚ) / 576460752303423488, (128840255357691 : ℚ) / 288230376151711744⟩], ![⟨(3525733748705871 : ℚ) / 1152921504606846976, (3728263378408699 : ℚ) / 1152921504606846976⟩, ⟨(-978923285855807 : ℚ) / 288230376151711744, (-1872456844386383 : ℚ) / 576460752303423488⟩, ⟨(2912748526765597 : ℚ) / 1152921504606846976, (3075786643425689 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.N0ReturnTrace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
