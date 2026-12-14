/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState12
import ABCFlow.Leg6Data.Q3TangentState11
import ABCFlow.Leg6Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(-8107869933617 : ℚ) / 576460752303423488, (-15674966359469 : ℚ) / 1152921504606846976⟩, ⟨(-14637229834339 : ℚ) / 1152921504606846976, (-13511779417569 : ℚ) / 1152921504606846976⟩, ⟨(37396356891 : ℚ) / 36028797018963968, (1350574726875 : ℚ) / 1152921504606846976⟩], ![⟨(-63509175109483 : ℚ) / 1152921504606846976, (-53540973927785 : ℚ) / 1152921504606846976⟩, ⟨(150392593863709 : ℚ) / 1152921504606846976, (81908062811753 : ℚ) / 576460752303423488⟩, ⟨(86927750597527 : ℚ) / 576460752303423488, (198584460961347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg6Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
