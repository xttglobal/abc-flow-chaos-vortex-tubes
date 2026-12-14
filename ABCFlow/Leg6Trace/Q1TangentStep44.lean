/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState45
import ABCFlow.Leg6Data.Q1TangentState44
import ABCFlow.Leg6Trace.Q1Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(2785430595223 : ℚ) / 288230376151711744, (6294633134089 : ℚ) / 576460752303423488⟩, ⟨(-2893793062201 : ℚ) / 144115188075855872, (-22961266875237 : ℚ) / 1152921504606846976⟩, ⟨(10467767593595 : ℚ) / 1152921504606846976, (1525897374927 : ℚ) / 144115188075855872⟩], ![⟨(43613403125465 : ℚ) / 288230376151711744, (44600001560481 : ℚ) / 288230376151711744⟩, ⟨(38540497515799 : ℚ) / 576460752303423488, (129982460869209 : ℚ) / 1152921504606846976⟩, ⟨(32916797700111 : ℚ) / 72057594037927936, (17396735728395 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg6Trace.Q1.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
