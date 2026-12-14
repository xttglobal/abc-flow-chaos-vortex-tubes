/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState106
import ABCFlow.Leg2Data.Q3TangentState105
import ABCFlow.Leg2Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-43982436630201 : ℚ) / 576460752303423488, (-15196441258371 : ℚ) / 288230376151711744⟩, ⟨(-145007334835039 : ℚ) / 288230376151711744, (-499655255342639 : ℚ) / 1152921504606846976⟩, ⟨(-634713895440009 : ℚ) / 1152921504606846976, (-275492721439893 : ℚ) / 576460752303423488⟩], ![⟨(-228927814599439 : ℚ) / 1152921504606846976, (-59022752087727 : ℚ) / 576460752303423488⟩, ⟨(-2275349963750245 : ℚ) / 1152921504606846976, (-1951008068715581 : ℚ) / 1152921504606846976⟩, ⟨(-2407314225609021 : ℚ) / 1152921504606846976, (-519614135301525 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg2Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
