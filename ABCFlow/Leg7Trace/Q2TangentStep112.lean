/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState113
import ABCFlow.Leg7Data.Q2TangentState112
import ABCFlow.Leg7Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(2292751566153 : ℚ) / 72057594037927936, (14503867533141 : ℚ) / 288230376151711744⟩, ⟨(-40010675035031 : ℚ) / 144115188075855872, (-267181441575919 : ℚ) / 1152921504606846976⟩, ⟨(-12532918888699 : ℚ) / 36028797018963968, (-357697822494413 : ℚ) / 1152921504606846976⟩], ![⟨(256058854055619 : ℚ) / 1152921504606846976, (83887104906901 : ℚ) / 288230376151711744⟩, ⟨(-1143396197260095 : ℚ) / 1152921504606846976, (-936688482134919 : ℚ) / 1152921504606846976⟩, ⟨(-1427243186611889 : ℚ) / 1152921504606846976, (-1273640120515821 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg7Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
