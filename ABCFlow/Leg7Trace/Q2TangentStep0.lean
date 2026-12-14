/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg7Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-5009 : ℚ) / 1152921504606846976, (5009 : ℚ) / 1152921504606846976⟩, ⟨(-5373 : ℚ) / 1152921504606846976, (5373 : ℚ) / 1152921504606846976⟩, ⟨(-309 : ℚ) / 72057594037927936, (309 : ℚ) / 72057594037927936⟩], ![⟨(-1067283 : ℚ) / 1152921504606846976, (266821 : ℚ) / 288230376151711744⟩, ⟨(-572441 : ℚ) / 576460752303423488, (1144883 : ℚ) / 1152921504606846976⟩, ⟨(-526643 : ℚ) / 576460752303423488, (1053287 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-215837571721 : ℚ) / 288230376151711744, (-833960297909 : ℚ) / 1152921504606846976⟩, ⟨(-463171877349 : ℚ) / 288230376151711744, (-872641411399 : ℚ) / 576460752303423488⟩, ⟨(-2368395239 : ℚ) / 1152921504606846976, (59363691511 : ℚ) / 288230376151711744⟩], ![⟨(-366261749879 : ℚ) / 1125899906842624, (-372216888386091 : ℚ) / 1152921504606846976⟩, ⟨(136952861903623 : ℚ) / 1152921504606846976, (183392900674023 : ℚ) / 1152921504606846976⟩, ⟨(-14002134519993 : ℚ) / 1152921504606846976, (168969634113 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg7Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
