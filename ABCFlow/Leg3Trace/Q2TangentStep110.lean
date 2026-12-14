/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState111
import ABCFlow.Leg3Data.Q2TangentState110
import ABCFlow.Leg3Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(779482091101 : ℚ) / 72057594037927936, (29971329845007 : ℚ) / 1152921504606846976⟩, ⟨(-144680448554451 : ℚ) / 576460752303423488, (-30560354740291 : ℚ) / 144115188075855872⟩, ⟨(-86583321217939 : ℚ) / 288230376151711744, (-306136406881615 : ℚ) / 1152921504606846976⟩], ![⟨(40337822389735 : ℚ) / 288230376151711744, (233970756120769 : ℚ) / 1152921504606846976⟩, ⟨(-592180549677909 : ℚ) / 576460752303423488, (-987854044281963 : ℚ) / 1152921504606846976⟩, ⟨(-1401501305515365 : ℚ) / 1152921504606846976, (-1239571205220401 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg3Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
