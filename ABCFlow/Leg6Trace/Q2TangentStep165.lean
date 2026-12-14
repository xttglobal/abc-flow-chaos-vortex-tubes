/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState166
import ABCFlow.Leg6Data.Q2TangentState165
import ABCFlow.Leg6Trace.Q2Step165

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step165 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step165
  inputBox := box165
  outputBox := box166
  tubeBox := ![![⟨(68838372302291 : ℚ) / 576460752303423488, (93499215680879 : ℚ) / 576460752303423488⟩, ⟨(239947905912571 : ℚ) / 288230376151711744, (557962002392099 : ℚ) / 576460752303423488⟩, ⟨(130461498541931 : ℚ) / 144115188075855872, (1207754911732467 : ℚ) / 1152921504606846976⟩], ![⟨(-31228627268925 : ℚ) / 144115188075855872, (-26364202551921 : ℚ) / 288230376151711744⟩, ⟨(-2863238051293351 : ℚ) / 1152921504606846976, (-1217798908627861 : ℚ) / 576460752303423488⟩, ⟨(-1436053055898635 : ℚ) / 576460752303423488, (-152108457421807 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step165_accepted : step165.check = true := by
  apply step165.check_of_parts ABCFlow.Leg6Trace.Q2.step165_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
