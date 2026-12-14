/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState106
import ABCFlow.Leg4Data.Q1TangentState105
import ABCFlow.Leg4Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-35120740279717 : ℚ) / 288230376151711744, (-55202230537295 : ℚ) / 576460752303423488⟩, ⟨(-798283195635323 : ℚ) / 1152921504606846976, (-696898631251369 : ℚ) / 1152921504606846976⟩, ⟨(-861130526466081 : ℚ) / 1152921504606846976, (-94700362160389 : ℚ) / 144115188075855872⟩], ![⟨(-392157792392791 : ℚ) / 1152921504606846976, (-139529961064155 : ℚ) / 576460752303423488⟩, ⟨(-346486200524503 : ℚ) / 144115188075855872, (-1202328136528267 : ℚ) / 576460752303423488⟩, ⟨(-2906581973404141 : ℚ) / 1152921504606846976, (-1268632092788949 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg4Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
