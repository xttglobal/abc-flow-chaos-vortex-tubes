/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState68
import ABCFlow.Leg6Data.Q1TangentState67
import ABCFlow.Leg6Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(-15677360652559 : ℚ) / 144115188075855872, (-29729495866621 : ℚ) / 288230376151711744⟩, ⟨(-153251498186119 : ℚ) / 1152921504606846976, (-2276009793969 : ℚ) / 18014398509481984⟩, ⟨(99215268718545 : ℚ) / 1152921504606846976, (13651009705979 : ℚ) / 144115188075855872⟩], ![⟨(-1105098108692655 : ℚ) / 1152921504606846976, (-1044680160999055 : ℚ) / 1152921504606846976⟩, ⟨(-779988729480471 : ℚ) / 576460752303423488, (-1495374737594765 : ℚ) / 1152921504606846976⟩, ⟨(940415766588117 : ℚ) / 1152921504606846976, (527891122898885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg6Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
