/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState73
import ABCFlow.Leg6Data.Q0TangentState72
import ABCFlow.Leg6Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(-19643494019127 : ℚ) / 288230376151711744, (-67435094267087 : ℚ) / 1152921504606846976⟩, ⟨(-104711270248795 : ℚ) / 1152921504606846976, (-93951855679737 : ℚ) / 1152921504606846976⟩, ⟨(17357373877197 : ℚ) / 576460752303423488, (48193095294373 : ℚ) / 1152921504606846976⟩], ![⟨(-336787319707851 : ℚ) / 576460752303423488, (-569402536162919 : ℚ) / 1152921504606846976⟩, ⟨(-1143408106520411 : ℚ) / 1152921504606846976, (-65583228400673 : ℚ) / 72057594037927936⟩, ⟨(14957958135689 : ℚ) / 72057594037927936, (192586036135505 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg6Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
