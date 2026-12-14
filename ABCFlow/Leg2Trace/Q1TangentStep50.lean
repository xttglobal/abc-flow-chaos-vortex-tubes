/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState51
import ABCFlow.Leg2Data.Q1TangentState50
import ABCFlow.Leg2Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(42300504849589 : ℚ) / 288230376151711744, (198127377137139 : ℚ) / 1152921504606846976⟩, ⟨(-38141983320031 : ℚ) / 288230376151711744, (-63739171500765 : ℚ) / 576460752303423488⟩, ⟨(122976761753353 : ℚ) / 1152921504606846976, (145414850078545 : ℚ) / 1152921504606846976⟩], ![⟨(967952413771751 : ℚ) / 1152921504606846976, (570896335975153 : ℚ) / 576460752303423488⟩, ⟨(-1370847620420029 : ℚ) / 1152921504606846976, (-1236047116120855 : ℚ) / 1152921504606846976⟩, ⟨(352766009324009 : ℚ) / 1152921504606846976, (131319726055937 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg2Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
