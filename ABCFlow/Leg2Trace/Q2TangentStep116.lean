/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState117
import ABCFlow.Leg2Data.Q2TangentState116
import ABCFlow.Leg2Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111729793173745 : ℚ) / 1152921504606846976, (134358814245507 : ℚ) / 1152921504606846976⟩, ⟨(-10862981323801 : ℚ) / 144115188075855872, (-25170506818275 : ℚ) / 576460752303423488⟩, ⟨(-65002637466767 : ℚ) / 288230376151711744, (-63398544014561 : ℚ) / 288230376151711744⟩], ![⟨(139250961045161 : ℚ) / 288230376151711744, (664699114757381 : ℚ) / 1152921504606846976⟩, ⟨(-17218301774159 : ℚ) / 72057594037927936, (-105569149692141 : ℚ) / 1152921504606846976⟩, ⟨(-139136394366267 : ℚ) / 144115188075855872, (-1055117745303509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg2Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
