/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState75
import ABCFlow.Leg4Data.Q1TangentState74
import ABCFlow.Leg4Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(222781750650491 : ℚ) / 1152921504606846976, (254097303183477 : ℚ) / 1152921504606846976⟩, ⟨(-32116435904015 : ℚ) / 144115188075855872, (-229646680589663 : ℚ) / 1152921504606846976⟩, ⟨(-11081848630363 : ℚ) / 1152921504606846976, (32836084360243 : ℚ) / 1152921504606846976⟩], ![⟨(244088345839161 : ℚ) / 288230376151711744, (1164978460608865 : ℚ) / 1152921504606846976⟩, ⟨(-1415007294437073 : ℚ) / 1152921504606846976, (-1229679662402919 : ℚ) / 1152921504606846976⟩, ⟨(365047303987617 : ℚ) / 1152921504606846976, (292591132917409 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg4Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
