/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState100
import ABCFlow.Leg3Data.Q0TangentState99
import ABCFlow.Leg3Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-215733289267865 : ℚ) / 1152921504606846976, (-50042255091635 : ℚ) / 288230376151711744⟩, ⟨(-1013033319440653 : ℚ) / 1152921504606846976, (-230382157111 : ℚ) / 281474976710656⟩, ⟨(-533071491950217 : ℚ) / 576460752303423488, (-62537306931563 : ℚ) / 72057594037927936⟩], ![⟨(-799353083846509 : ℚ) / 1152921504606846976, (-718674891392703 : ℚ) / 1152921504606846976⟩, ⟨(-2050201037218801 : ℚ) / 576460752303423488, (-3800463965339323 : ℚ) / 1152921504606846976⟩, ⟨(-4193781970173351 : ℚ) / 1152921504606846976, (-1956723660903969 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg3Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
