/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState44
import ABCFlow.Leg7Data.Q3TangentState43
import ABCFlow.Leg7Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(28764882640595 : ℚ) / 576460752303423488, (16804301536973 : ℚ) / 288230376151711744⟩, ⟨(-21144540042007 : ℚ) / 576460752303423488, (-8765188187593 : ℚ) / 288230376151711744⟩, ⟨(39063417958885 : ℚ) / 1152921504606846976, (45834705050051 : ℚ) / 1152921504606846976⟩], ![⟨(280433407420983 : ℚ) / 1152921504606846976, (20816602987419 : ℚ) / 72057594037927936⟩, ⟨(-461590180494977 : ℚ) / 576460752303423488, (-906190541451877 : ℚ) / 1152921504606846976⟩, ⟨(-487626975738719 : ℚ) / 1152921504606846976, (-211009929120033 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg7Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
