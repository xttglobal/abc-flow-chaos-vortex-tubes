/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg6Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-1853 : ℚ) / 576460752303423488, (3707 : ℚ) / 1152921504606846976⟩, ⟨(-3977 : ℚ) / 1152921504606846976, (1989 : ℚ) / 576460752303423488⟩, ⟨(-235 : ℚ) / 72057594037927936, (235 : ℚ) / 72057594037927936⟩], ![⟨(-15659 : ℚ) / 576460752303423488, (15659 : ℚ) / 576460752303423488⟩, ⟨(-33615 : ℚ) / 1152921504606846976, (16807 : ℚ) / 576460752303423488⟩, ⟨(-31767 : ℚ) / 1152921504606846976, (31767 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-12286663822207 : ℚ) / 1152921504606846976, (-12269830858075 : ℚ) / 1152921504606846976⟩, ⟨(-1327096597391 : ℚ) / 1152921504606846976, (101058766201 : ℚ) / 576460752303423488⟩, ⟨(-4715670559 : ℚ) / 1152921504606846976, (78329976085 : ℚ) / 288230376151711744⟩], ![⟨(-7252934679 : ℚ) / 36028797018963968, (1522275652925 : ℚ) / 1152921504606846976⟩, ⟨(103663309768877 : ℚ) / 1152921504606846976, (104020283408575 : ℚ) / 1152921504606846976⟩, ⟨(-20364771369 : ℚ) / 1152921504606846976, (12942489555607 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg6Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
