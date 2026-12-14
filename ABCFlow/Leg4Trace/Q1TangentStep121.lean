/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState122
import ABCFlow.Leg4Data.Q1TangentState121
import ABCFlow.Leg4Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(211557649097269 : ℚ) / 1152921504606846976, (126188751967295 : ℚ) / 576460752303423488⟩, ⟨(18969374553043 : ℚ) / 576460752303423488, (22260908930895 : ℚ) / 288230376151711744⟩, ⟨(-358228924488059 : ℚ) / 1152921504606846976, (-324639501684673 : ℚ) / 1152921504606846976⟩], ![⟨(108814702033335 : ℚ) / 144115188075855872, (1050465118206029 : ℚ) / 1152921504606846976⟩, ⟨(247477987462319 : ℚ) / 1152921504606846976, (461989377321391 : ℚ) / 1152921504606846976⟩, ⟨(-355047974354951 : ℚ) / 288230376151711744, (-1249437047384871 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg4Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
