/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState26
import ABCFlow.Leg7Data.Q3TangentState25
import ABCFlow.Leg7Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2314848228615 : ℚ) / 576460752303423488, (1311823173429 : ℚ) / 288230376151711744⟩, ⟨(-57635556859 : ℚ) / 72057594037927936, (-360488482943 : ℚ) / 576460752303423488⟩, ⟨(2117270171113 : ℚ) / 576460752303423488, (584300566589 : ℚ) / 144115188075855872⟩], ![⟨(-13694224207753 : ℚ) / 576460752303423488, (-19445790576929 : ℚ) / 1152921504606846976⟩, ⟨(-703358147827159 : ℚ) / 1152921504606846976, (-168539306736381 : ℚ) / 288230376151711744⟩, ⟨(-165557841845357 : ℚ) / 288230376151711744, (-317813519014759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg7Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
