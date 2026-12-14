/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState161
import ABCFlow.Leg6Data.Q1TangentState160
import ABCFlow.Leg6Trace.Q1Step160

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step160 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step160
  inputBox := box160
  outputBox := box161
  tubeBox := ![![⟨(346765650213495 : ℚ) / 1152921504606846976, (381697001211215 : ℚ) / 1152921504606846976⟩, ⟨(1681780679613421 : ℚ) / 1152921504606846976, (458212407651699 : ℚ) / 288230376151711744⟩, ⟨(447097788675125 : ℚ) / 288230376151711744, (60496122463755 : ℚ) / 36028797018963968⟩], ![⟨(-406319432536675 : ℚ) / 576460752303423488, (-341321757165683 : ℚ) / 576460752303423488⟩, ⟨(-4613765598401327 : ℚ) / 1152921504606846976, (-4179305706483235 : ℚ) / 1152921504606846976⟩, ⟨(-4606878329950977 : ℚ) / 1152921504606846976, (-261540687050547 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step160_accepted : step160.check = true := by
  apply step160.check_of_parts ABCFlow.Leg6Trace.Q1.step160_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
