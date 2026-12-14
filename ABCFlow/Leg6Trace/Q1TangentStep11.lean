/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState12
import ABCFlow.Leg6Data.Q1TangentState11
import ABCFlow.Leg6Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(-16217318843093 : ℚ) / 1152921504606846976, (-7838137116891 : ℚ) / 576460752303423488⟩, ⟨(-14637254093991 : ℚ) / 1152921504606846976, (-3377960242277 : ℚ) / 288230376151711744⟩, ⟨(1197720577333 : ℚ) / 1152921504606846976, (675677859383 : ℚ) / 576460752303423488⟩], ![⟨(-31748686430603 : ℚ) / 576460752303423488, (-6691181862423 : ℚ) / 144115188075855872⟩, ⟨(37597457655587 : ℚ) / 288230376151711744, (81905658774241 : ℚ) / 576460752303423488⟩, ⟨(173847446199335 : ℚ) / 1152921504606846976, (198574400349455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg6Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
