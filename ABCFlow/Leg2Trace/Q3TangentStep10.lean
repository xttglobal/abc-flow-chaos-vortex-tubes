/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState11
import ABCFlow.Leg2Data.Q3TangentState10
import ABCFlow.Leg2Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(42244602699 : ℚ) / 288230376151711744, (89616758045 : ℚ) / 288230376151711744⟩, ⟨(-1302992872197 : ℚ) / 1152921504606846976, (-570495985043 : ℚ) / 576460752303423488⟩, ⟨(1266437986021 : ℚ) / 1152921504606846976, (1310381288573 : ℚ) / 1152921504606846976⟩], ![⟨(-130435842290023 : ℚ) / 576460752303423488, (-14664586684001 : ℚ) / 72057594037927936⟩, ⟨(-67722444787971 : ℚ) / 288230376151711744, (-120049436820103 : ℚ) / 576460752303423488⟩, ⟨(-28933248858687 : ℚ) / 144115188075855872, (-50653734169155 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg2Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
