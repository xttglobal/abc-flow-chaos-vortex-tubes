/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState118
import ABCFlow.Leg6Data.Q1TangentState117
import ABCFlow.Leg6Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(-741503104848507 : ℚ) / 1152921504606846976, (-326021617959961 : ℚ) / 576460752303423488⟩, ⟨(517938398026249 : ℚ) / 1152921504606846976, (605800657014599 : ℚ) / 1152921504606846976⟩, ⟨(-71370434457081 : ℚ) / 144115188075855872, (-503649055833005 : ℚ) / 1152921504606846976⟩], ![⟨(1429705877013617 : ℚ) / 576460752303423488, (3274238898057547 : ℚ) / 1152921504606846976⟩, ⟨(-3443151201066693 : ℚ) / 1152921504606846976, (-3044816729049459 : ℚ) / 1152921504606846976⟩, ⟨(2031691350263545 : ℚ) / 1152921504606846976, (2429234673185805 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg6Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
