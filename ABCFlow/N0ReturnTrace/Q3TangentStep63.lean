/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState64
import ABCFlow.N0ReturnData.Q3TangentState63
import ABCFlow.N0ReturnTrace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(653566883827245 : ℚ) / 1152921504606846976, (685083753268035 : ℚ) / 1152921504606846976⟩, ⟨(-643817227004783 : ℚ) / 1152921504606846976, (-619744680525893 : ℚ) / 1152921504606846976⟩, ⟨(482599604074241 : ℚ) / 1152921504606846976, (258368932192257 : ℚ) / 576460752303423488⟩], ![⟨(3554268133722395 : ℚ) / 1152921504606846976, (3756343177982387 : ℚ) / 1152921504606846976⟩, ⟨(-985561787677687 : ℚ) / 288230376151711744, (-3772318041039079 : ℚ) / 1152921504606846976⟩, ⟨(733678345710483 : ℚ) / 288230376151711744, (1548667500066331 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.N0ReturnTrace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
