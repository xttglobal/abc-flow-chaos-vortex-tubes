/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState76
import ABCFlow.Leg4Data.Q0TangentState75
import ABCFlow.Leg4Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(201286290104497 : ℚ) / 1152921504606846976, (28466091507491 : ℚ) / 144115188075855872⟩, ⟨(-235889445691009 : ℚ) / 1152921504606846976, (-107314262428231 : ℚ) / 576460752303423488⟩, ⟨(-23828581721851 : ℚ) / 576460752303423488, (-7408102958955 : ℚ) / 1152921504606846976⟩], ![⟨(422684880750823 : ℚ) / 576460752303423488, (62819773506305 : ℚ) / 72057594037927936⟩, ⟨(-1263649027185491 : ℚ) / 1152921504606846976, (-277950696857533 : ℚ) / 288230376151711744⟩, ⟨(47829272616435 : ℚ) / 288230376151711744, (96970216540319 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg4Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
