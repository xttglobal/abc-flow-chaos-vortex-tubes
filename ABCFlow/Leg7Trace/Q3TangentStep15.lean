/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState16
import ABCFlow.Leg7Data.Q3TangentState15
import ABCFlow.Leg7Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1221595474339 : ℚ) / 1152921504606846976, (722180719659 : ℚ) / 576460752303423488⟩, ⟨(-700206557567 : ℚ) / 1152921504606846976, (-72102630235 : ℚ) / 144115188075855872⟩, ⟨(1729618506899 : ℚ) / 1152921504606846976, (232801041607 : ℚ) / 144115188075855872⟩], ![⟨(-72562517230387 : ℚ) / 576460752303423488, (-62827698824677 : ℚ) / 576460752303423488⟩, ⟨(-101955512623127 : ℚ) / 288230376151711744, (-94847946206337 : ℚ) / 288230376151711744⟩, ⟨(-186871403373 : ℚ) / 562949953421312, (-354289176286987 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg7Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
