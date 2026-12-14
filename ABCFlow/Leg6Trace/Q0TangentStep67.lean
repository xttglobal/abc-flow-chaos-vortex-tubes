/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState68
import ABCFlow.Leg6Data.Q0TangentState67
import ABCFlow.Leg6Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(-125298942983435 : ℚ) / 1152921504606846976, (-118794025706493 : ℚ) / 1152921504606846976⟩, ⟨(-76562870423453 : ℚ) / 576460752303423488, (-145535661882587 : ℚ) / 1152921504606846976⟩, ⟨(24770269806787 : ℚ) / 288230376151711744, (13634551430743 : ℚ) / 144115188075855872⟩], ![⟨(-1102358612547575 : ℚ) / 1152921504606846976, (-1041993111825969 : ℚ) / 1152921504606846976⟩, ⟨(-1557111356660349 : ℚ) / 1152921504606846976, (-373143949894937 : ℚ) / 288230376151711744⟩, ⟨(468910294766839 : ℚ) / 576460752303423488, (1053114535254471 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg6Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
