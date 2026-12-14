/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState39
import ABCFlow.Leg6Data.Q3TangentState38
import ABCFlow.Leg6Trace.Q3Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(16101202578177 : ℚ) / 1152921504606846976, (8205355206357 : ℚ) / 576460752303423488⟩, ⟨(-28976094166617 : ℚ) / 1152921504606846976, (-26957563956507 : ℚ) / 1152921504606846976⟩, ⟨(-798144590415 : ℚ) / 576460752303423488, (1003099278841 : ℚ) / 1152921504606846976⟩], ![⟨(66710112393555 : ℚ) / 1152921504606846976, (52738414966809 : ℚ) / 576460752303423488⟩, ⟨(444515523486799 : ℚ) / 1152921504606846976, (134670644458795 : ℚ) / 288230376151711744⟩, ⟨(47938354082515 : ℚ) / 72057594037927936, (52701845883089 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg6Trace.Q3.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
