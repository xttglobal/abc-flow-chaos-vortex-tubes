/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg7Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-2505 : ℚ) / 576460752303423488, (2505 : ℚ) / 576460752303423488⟩, ⟨(-2687 : ℚ) / 576460752303423488, (2687 : ℚ) / 576460752303423488⟩, ⟨(-4945 : ℚ) / 1152921504606846976, (4945 : ℚ) / 1152921504606846976⟩], ![⟨(-533657 : ℚ) / 576460752303423488, (533657 : ℚ) / 576460752303423488⟩, ⟨(-286219 : ℚ) / 288230376151711744, (1144877 : ℚ) / 1152921504606846976⟩, ⟨(-1053323 : ℚ) / 1152921504606846976, (1053323 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-107919459259 : ℚ) / 144115188075855872, (-833925987117 : ℚ) / 1152921504606846976⟩, ⟨(-1852680880083 : ℚ) / 1152921504606846976, (-1745282880435 : ℚ) / 1152921504606846976⟩, ⟨(-74068719 : ℚ) / 36028797018963968, (237484855203 : ℚ) / 1152921504606846976⟩], ![⟨(-375055652222217 : ℚ) / 1152921504606846976, (-186108505526741 : ℚ) / 576460752303423488⟩, ⟨(68477306428799 : ℚ) / 576460752303423488, (91696461983271 : ℚ) / 576460752303423488⟩, ⟨(-13987005380143 : ℚ) / 1152921504606846976, (84597940603 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg7Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
