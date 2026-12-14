/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState74
import ABCFlow.Leg6Data.Q1TangentState73
import ABCFlow.Leg6Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(-17144270970295 : ℚ) / 288230376151711744, (-29087991495983 : ℚ) / 576460752303423488⟩, ⟨(-47688546712309 : ℚ) / 576460752303423488, (-42841851827961 : ℚ) / 576460752303423488⟩, ⟨(11586166879205 : ℚ) / 576460752303423488, (17932256462573 : ℚ) / 576460752303423488⟩], ![⟨(-581738381970301 : ℚ) / 1152921504606846976, (-121048810023045 : ℚ) / 288230376151711744⟩, ⟨(-532757721257021 : ℚ) / 576460752303423488, (-122753696239557 : ℚ) / 144115188075855872⟩, ⟨(57298246671761 : ℚ) / 576460752303423488, (252341897467965 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg6Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
