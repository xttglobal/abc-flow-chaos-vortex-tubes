/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState42
import ABCFlow.Leg4Data.Q1TangentState41
import ABCFlow.Leg4Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(9026461039339 : ℚ) / 288230376151711744, (42147551981497 : ℚ) / 1152921504606846976⟩, ⟨(-25557480894323 : ℚ) / 1152921504606846976, (-21139003280703 : ℚ) / 1152921504606846976⟩, ⟨(12375922151593 : ℚ) / 576460752303423488, (28944127672007 : ℚ) / 1152921504606846976⟩], ![⟨(42508498148129 : ℚ) / 288230376151711744, (101649612615461 : ℚ) / 576460752303423488⟩, ⟨(-787130450425583 : ℚ) / 1152921504606846976, (-782980608712851 : ℚ) / 1152921504606846976⟩, ⟨(-520623417339981 : ℚ) / 1152921504606846976, (-118457551197587 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg4Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
