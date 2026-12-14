/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState61
import ABCFlow.Leg6Data.Q1TangentState60
import ABCFlow.Leg6Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(-10960159593627 : ℚ) / 144115188075855872, (-18720546815531 : ℚ) / 288230376151711744⟩, ⟨(-119654542876869 : ℚ) / 1152921504606846976, (-53267025737293 : ℚ) / 576460752303423488⟩, ⟨(42571249204809 : ℚ) / 576460752303423488, (95059339201513 : ℚ) / 1152921504606846976⟩], ![⟨(-182980762503377 : ℚ) / 288230376151711744, (-607535732638757 : ℚ) / 1152921504606846976⟩, ⟨(-1171870695775969 : ℚ) / 1152921504606846976, (-1032971739638847 : ℚ) / 1152921504606846976⟩, ⟨(116856019310177 : ℚ) / 144115188075855872, (508848794139309 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg6Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
