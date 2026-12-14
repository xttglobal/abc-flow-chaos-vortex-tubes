/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState89
import ABCFlow.N0ReturnData.Q2TangentState88
import ABCFlow.N0ReturnTrace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-13688965752377 : ℚ) / 576460752303423488, (1730065412637 : ℚ) / 1152921504606846976⟩, ⟨(-158211447605151 : ℚ) / 288230376151711744, (-138708350580091 : ℚ) / 288230376151711744⟩, ⟨(-339285140552183 : ℚ) / 576460752303423488, (-151063820279973 : ℚ) / 288230376151711744⟩], ![⟨(-167137360083961 : ℚ) / 1152921504606846976, (-67278442439341 : ℚ) / 1152921504606846976⟩, ⟨(-2346675229825157 : ℚ) / 1152921504606846976, (-515675236013309 : ℚ) / 288230376151711744⟩, ⟨(-2308421440920273 : ℚ) / 1152921504606846976, (-1011957820298379 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.N0ReturnTrace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
