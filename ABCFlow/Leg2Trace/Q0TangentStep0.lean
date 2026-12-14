/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg2Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-145 : ℚ) / 36028797018963968, (145 : ℚ) / 36028797018963968⟩, ⟨(-2483 : ℚ) / 576460752303423488, (2483 : ℚ) / 576460752303423488⟩, ⟨(-4579 : ℚ) / 1152921504606846976, (4579 : ℚ) / 1152921504606846976⟩], ![⟨(-270219 : ℚ) / 288230376151711744, (1080877 : ℚ) / 1152921504606846976⟩, ⟨(-289239 : ℚ) / 288230376151711744, (1156955 : ℚ) / 1152921504606846976⟩, ⟨(-533511 : ℚ) / 576460752303423488, (1067021 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-775459984995 : ℚ) / 1152921504606846976, (-746174669395 : ℚ) / 1152921504606846976⟩, ⟨(-424663533993 : ℚ) / 288230376151711744, (-801288354253 : ℚ) / 576460752303423488⟩, ⟨(-2272224251 : ℚ) / 1152921504606846976, (109668099599 : ℚ) / 576460752303423488⟩], ![⟨(-23552671509191 : ℚ) / 72057594037927936, (-373842006518185 : ℚ) / 1152921504606846976⟩, ⟨(133567096064527 : ℚ) / 1152921504606846976, (180085692545639 : ℚ) / 1152921504606846976⟩, ⟨(-12580898005969 : ℚ) / 1152921504606846976, (11258871365 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg2Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
