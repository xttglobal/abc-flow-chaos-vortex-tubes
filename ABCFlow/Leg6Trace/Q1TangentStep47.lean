/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState48
import ABCFlow.Leg6Data.Q1TangentState47
import ABCFlow.Leg6Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(1289694207623 : ℚ) / 288230376151711744, (233343264009 : ℚ) / 36028797018963968⟩, ⟨(-13062245614995 : ℚ) / 576460752303423488, (-12342575672075 : ℚ) / 576460752303423488⟩, ⟨(15913623260075 : ℚ) / 1152921504606846976, (9007894122095 : ℚ) / 576460752303423488⟩], ![⟨(71376233644775 : ℚ) / 576460752303423488, (158798939274231 : ℚ) / 1152921504606846976⟩, ⟨(-7281115127879 : ℚ) / 144115188075855872, (-790128841283 : ℚ) / 72057594037927936⟩, ⟨(487603507300791 : ℚ) / 1152921504606846976, (500824033303397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg6Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
