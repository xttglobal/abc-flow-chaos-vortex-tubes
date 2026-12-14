/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState147
import ABCFlow.Leg6Data.Q3TangentState146
import ABCFlow.Leg6Trace.Q3Step146

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step146 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step146
  inputBox := box146
  outputBox := box147
  tubeBox := ![![⟨(-106282246425479 : ℚ) / 1152921504606846976, (-36176438846299 : ℚ) / 576460752303423488⟩, ⟨(633420718907911 : ℚ) / 1152921504606846976, (181131331899825 : ℚ) / 288230376151711744⟩, ⟨(728354616535581 : ℚ) / 1152921504606846976, (410356897907351 : ℚ) / 576460752303423488⟩], ![⟨(56981080583 : ℚ) / 576460752303423488, (23306000224841 : ℚ) / 288230376151711744⟩, ⟨(-989640480802003 : ℚ) / 576460752303423488, (-435153592716709 : ℚ) / 288230376151711744⟩, ⟨(-1774077382748289 : ℚ) / 1152921504606846976, (-376036081008725 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step146_accepted : step146.check = true := by
  apply step146.check_of_parts ABCFlow.Leg6Trace.Q3.step146_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
