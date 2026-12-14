/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState145
import ABCFlow.Leg6Data.Q1TangentState144
import ABCFlow.Leg6Trace.Q1Step144

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step144 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step144
  inputBox := box144
  outputBox := box145
  tubeBox := ![![⟨(-157319418653105 : ℚ) / 1152921504606846976, (-131047864921789 : ℚ) / 1152921504606846976⟩, ⟨(249560981738283 : ℚ) / 576460752303423488, (141121441045371 : ℚ) / 288230376151711744⟩, ⟨(290345599023877 : ℚ) / 576460752303423488, (655108047053261 : ℚ) / 1152921504606846976⟩], ![⟨(153005397936747 : ℚ) / 1152921504606846976, (29701213557173 : ℚ) / 144115188075855872⟩, ⟨(-200729125624727 : ℚ) / 144115188075855872, (-1442970046011413 : ℚ) / 1152921504606846976⟩, ⟨(-1331876598509955 : ℚ) / 1152921504606846976, (-277536532964671 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step144_accepted : step144.check = true := by
  apply step144.check_of_parts ABCFlow.Leg6Trace.Q1.step144_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
