/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg6Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-3705 : ℚ) / 1152921504606846976, (3705 : ℚ) / 1152921504606846976⟩, ⟨(-3977 : ℚ) / 1152921504606846976, (497 : ℚ) / 144115188075855872⟩, ⟨(-235 : ℚ) / 72057594037927936, (235 : ℚ) / 72057594037927936⟩], ![⟨(-15659 : ℚ) / 576460752303423488, (15659 : ℚ) / 576460752303423488⟩, ⟨(-33615 : ℚ) / 1152921504606846976, (33615 : ℚ) / 1152921504606846976⟩, ⟨(-15883 : ℚ) / 576460752303423488, (31767 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-3071667528583 : ℚ) / 288230376151711744, (-12269830856083 : ℚ) / 1152921504606846976⟩, ⟨(-663548486141 : ℚ) / 576460752303423488, (202117343079 : ℚ) / 1152921504606846976⟩, ⟨(-2357489323 : ℚ) / 576460752303423488, (313318033323 : ℚ) / 1152921504606846976⟩], ![⟨(-230935110589 : ℚ) / 1152921504606846976, (190284491113 : ℚ) / 144115188075855872⟩, ⟨(103663380308953 : ℚ) / 1152921504606846976, (26005069294523 : ℚ) / 288230376151711744⟩, ⟨(-20365219905 : ℚ) / 1152921504606846976, (12942558645951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg6Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
