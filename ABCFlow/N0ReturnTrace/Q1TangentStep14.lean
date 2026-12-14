/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState15
import ABCFlow.N0ReturnData.Q1TangentState14
import ABCFlow.N0ReturnTrace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(502227439641 : ℚ) / 576460752303423488, (609263913629 : ℚ) / 576460752303423488⟩, ⟨(-776667759493 : ℚ) / 1152921504606846976, (-635867447681 : ℚ) / 1152921504606846976⟩, ⟨(816675827585 : ℚ) / 576460752303423488, (1747332580097 : ℚ) / 1152921504606846976⟩], ![⟨(-83018602457531 : ℚ) / 576460752303423488, (-36105093527933 : ℚ) / 288230376151711744⟩, ⟨(-377493012266951 : ℚ) / 1152921504606846976, (-175435719022767 : ℚ) / 576460752303423488⟩, ⟨(-343495489339821 : ℚ) / 1152921504606846976, (-39449091871117 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.N0ReturnTrace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
