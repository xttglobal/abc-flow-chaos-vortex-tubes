/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState22
import ABCFlow.Leg4Data.Q0TangentState21
import ABCFlow.Leg4Trace.Q0Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2314194093461 : ℚ) / 1152921504606846976, (163902764175 : ℚ) / 72057594037927936⟩, ⟨(-313751722977 : ℚ) / 1152921504606846976, (-70183000931 : ℚ) / 288230376151711744⟩, ⟨(2376080038493 : ℚ) / 1152921504606846976, (2613083470621 : ℚ) / 1152921504606846976⟩], ![⟨(-64946665290411 : ℚ) / 1152921504606846976, (-54604519453583 : ℚ) / 1152921504606846976⟩, ⟨(-71013229646821 : ℚ) / 144115188075855872, (-270232815795735 : ℚ) / 576460752303423488⟩, ⟨(-133566988755011 : ℚ) / 288230376151711744, (-507391661243875 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg4Trace.Q0.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
