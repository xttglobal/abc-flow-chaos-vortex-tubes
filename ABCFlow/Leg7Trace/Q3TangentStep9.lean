/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState10
import ABCFlow.Leg7Data.Q3TangentState9
import ABCFlow.Leg7Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-26785734373 : ℚ) / 1152921504606846976, (87881765653 : ℚ) / 576460752303423488⟩, ⟨(-201544184015 : ℚ) / 144115188075855872, (-1440167702941 : ℚ) / 1152921504606846976⟩, ⟨(658108212981 : ℚ) / 576460752303423488, (1361308224387 : ℚ) / 1152921504606846976⟩], ![⟨(-70998738163341 : ℚ) / 288230376151711744, (-128968949495825 : ℚ) / 576460752303423488⟩, ⟨(-119439840591537 : ℚ) / 576460752303423488, (-51266935852191 : ℚ) / 288230376151711744⟩, ⟨(-211661032818925 : ℚ) / 1152921504606846976, (-91343217250385 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg7Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
