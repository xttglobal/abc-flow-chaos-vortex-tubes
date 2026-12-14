/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState14
import ABCFlow.Leg2Data.Q2TangentState13
import ABCFlow.Leg2Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(185027259147 : ℚ) / 288230376151711744, (116820885685 : ℚ) / 144115188075855872⟩, ⟨(-53248894913 : ℚ) / 72057594037927936, (-353590187269 : ℚ) / 576460752303423488⟩, ⟨(358268921613 : ℚ) / 288230376151711744, (1519801204629 : ℚ) / 1152921504606846976⟩], ![⟨(-93785640352417 : ℚ) / 576460752303423488, (-41020555181245 : ℚ) / 288230376151711744⟩, ⟨(-175522666382371 : ℚ) / 576460752303423488, (-162087685793289 : ℚ) / 576460752303423488⟩, ⟨(-315957951431451 : ℚ) / 1152921504606846976, (-71935226700769 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg2Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
