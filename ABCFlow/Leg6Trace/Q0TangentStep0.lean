/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg6Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-3707 : ℚ) / 1152921504606846976, (1853 : ℚ) / 576460752303423488⟩, ⟨(-1989 : ℚ) / 576460752303423488, (3977 : ℚ) / 1152921504606846976⟩, ⟨(-3759 : ℚ) / 1152921504606846976, (3759 : ℚ) / 1152921504606846976⟩], ![⟨(-15659 : ℚ) / 576460752303423488, (31317 : ℚ) / 1152921504606846976⟩, ⟨(-33615 : ℚ) / 1152921504606846976, (33615 : ℚ) / 1152921504606846976⟩, ⟨(-31767 : ℚ) / 1152921504606846976, (15883 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-6143336630201 : ℚ) / 576460752303423488, (-12269830855089 : ℚ) / 1152921504606846976⟩, ⟨(-331774289931 : ℚ) / 288230376151711744, (101058624169 : ℚ) / 576460752303423488⟩, ⟨(-294664543 : ℚ) / 72057594037927936, (313317097745 : ℚ) / 1152921504606846976⟩], ![⟨(-115177852699 : ℚ) / 576460752303423488, (380569016721 : ℚ) / 288230376151711744⟩, ⟨(103663415579341 : ℚ) / 1152921504606846976, (104020274062561 : ℚ) / 1152921504606846976⟩, ⟨(-5091361027 : ℚ) / 288230376151711744, (12942593151647 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg6Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
