/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState43
import ABCFlow.Leg7Data.Q0TangentState42
import ABCFlow.Leg7Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(1543785455351 : ℚ) / 36028797018963968, (57655289867139 : ℚ) / 1152921504606846976⟩, ⟨(-17586394796391 : ℚ) / 576460752303423488, (-1820561339205 : ℚ) / 72057594037927936⟩, ⟨(16739763615025 : ℚ) / 576460752303423488, (9790618708057 : ℚ) / 288230376151711744⟩], ![⟨(29339758403315 : ℚ) / 144115188075855872, (17448822791351 : ℚ) / 72057594037927936⟩, ⟨(-28251453677307 : ℚ) / 36028797018963968, (-892543494183925 : ℚ) / 1152921504606846976⟩, ⟨(-271625338572611 : ℚ) / 576460752303423488, (-486154185919057 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg7Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
