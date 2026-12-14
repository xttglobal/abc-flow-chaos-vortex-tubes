/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState21
import ABCFlow.Leg6Data.Q1TangentState20
import ABCFlow.Leg6Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(-17300548988525 : ℚ) / 1152921504606846976, (-1034930852661 : ℚ) / 72057594037927936⟩, ⟨(-26815109234545 : ℚ) / 1152921504606846976, (-12557631903835 : ℚ) / 576460752303423488⟩, ⟨(-5175736318757 : ℚ) / 1152921504606846976, (-472531106719 : ℚ) / 144115188075855872⟩], ![⟨(-207513023263089 : ℚ) / 1152921504606846976, (-186591540187397 : ℚ) / 1152921504606846976⟩, ⟨(414747634814691 : ℚ) / 1152921504606846976, (118774872445987 : ℚ) / 288230376151711744⟩, ⟨(556629775807025 : ℚ) / 1152921504606846976, (631739329548565 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg6Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
