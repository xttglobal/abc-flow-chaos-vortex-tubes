/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState23
import ABCFlow.Leg8Data.Q1TangentState22
import ABCFlow.Leg8Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3413953174565 : ℚ) / 1152921504606846976, (1933258892903 : ℚ) / 576460752303423488⟩, ⟨(-481024758073 : ℚ) / 1152921504606846976, (-401929610723 : ℚ) / 1152921504606846976⟩, ⟨(3407604419825 : ℚ) / 1152921504606846976, (1875438056907 : ℚ) / 576460752303423488⟩], ![⟨(-13203070893329 : ℚ) / 288230376151711744, (-43074611161123 : ℚ) / 1152921504606846976⟩, ⟨(-74684329752803 : ℚ) / 144115188075855872, (-569715510716397 : ℚ) / 1152921504606846976⟩, ⟨(-559616394404525 : ℚ) / 1152921504606846976, (-4165759606157 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg8Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
