/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState16
import ABCFlow.Leg7Data.Q1TangentState15
import ABCFlow.Leg7Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1221792221561 : ℚ) / 1152921504606846976, (1444627861941 : ℚ) / 1152921504606846976⟩, ⟨(-699905112967 : ℚ) / 1152921504606846976, (-288246862907 : ℚ) / 576460752303423488⟩, ⟨(1730153741617 : ℚ) / 1152921504606846976, (931507021105 : ℚ) / 576460752303423488⟩], ![⟨(-145182221029917 : ℚ) / 1152921504606846976, (-125715887419533 : ℚ) / 1152921504606846976⟩, ⟨(-101937512241259 : ℚ) / 288230376151711744, (-379342179517433 : ℚ) / 1152921504606846976⟩, ⟨(-2988930171179 : ℚ) / 9007199254740992, (-177085128559747 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg7Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
