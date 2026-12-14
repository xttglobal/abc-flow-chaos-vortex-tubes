/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState161
import ABCFlow.Leg6Data.Q3TangentState160
import ABCFlow.Leg6Trace.Q3Step160

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step160 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step160
  inputBox := box160
  outputBox := box161
  tubeBox := ![![⟨(347778930833955 : ℚ) / 1152921504606846976, (382549804954783 : ℚ) / 1152921504606846976⟩, ⟨(421466762533615 : ℚ) / 288230376151711744, (1836603147669181 : ℚ) / 1152921504606846976⟩, ⟨(1792563659498657 : ℚ) / 1152921504606846976, (121227052670869 : ℚ) / 72057594037927936⟩], ![⟨(-204974829756853 : ℚ) / 288230376151711744, (-689572321029401 : ℚ) / 1152921504606846976⟩, ⟨(-580877991861299 : ℚ) / 144115188075855872, (-263185710302623 : ℚ) / 72057594037927936⟩, ⟨(-4640655802873747 : ℚ) / 1152921504606846976, (-263567858864355 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step160_accepted : step160.check = true := by
  apply step160.check_of_parts ABCFlow.Leg6Trace.Q3.step160_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
