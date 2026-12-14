/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState120
import ABCFlow.N0ReturnData.Q2TangentState119
import ABCFlow.N0ReturnTrace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(96267851549021 : ℚ) / 576460752303423488, (57385344051285 : ℚ) / 288230376151711744⟩, ⟨(19646943581279 : ℚ) / 1152921504606846976, (33367917645483 : ℚ) / 576460752303423488⟩, ⟨(-82601322332175 : ℚ) / 288230376151711744, (-301191207515891 : ℚ) / 1152921504606846976⟩], ![⟨(857225936912229 : ℚ) / 1152921504606846976, (256916902479563 : ℚ) / 288230376151711744⟩, ⟨(49588059836625 : ℚ) / 288230376151711744, (407402527157501 : ℚ) / 1152921504606846976⟩, ⟨(-1391782673478241 : ℚ) / 1152921504606846976, (-1233847443288005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.N0ReturnTrace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
