/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState28
import ABCFlow.Leg2Data.Q2TangentState27
import ABCFlow.Leg2Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5622701440469 : ℚ) / 1152921504606846976, (3203537397299 : ℚ) / 576460752303423488⟩, ⟨(-186454582773 : ℚ) / 144115188075855872, (-1151687838357 : ℚ) / 1152921504606846976⟩, ⟨(610170446053 : ℚ) / 144115188075855872, (2704888343265 : ℚ) / 576460752303423488⟩], ![⟨(-1446670442045 : ℚ) / 144115188075855872, (-3674651348885 : ℚ) / 1152921504606846976⟩, ⟨(-713408519745975 : ℚ) / 1152921504606846976, (-43178028286499 : ℚ) / 72057594037927936⟩, ⟨(-660320254328023 : ℚ) / 1152921504606846976, (-80158915129213 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg2Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
