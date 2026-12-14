/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg7Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-2505 : ℚ) / 576460752303423488, (2505 : ℚ) / 576460752303423488⟩, ⟨(-2687 : ℚ) / 576460752303423488, (2687 : ℚ) / 576460752303423488⟩, ⟨(-309 : ℚ) / 72057594037927936, (309 : ℚ) / 72057594037927936⟩], ![⟨(-266825 : ℚ) / 288230376151711744, (1067299 : ℚ) / 1152921504606846976⟩, ⟨(-71555 : ℚ) / 72057594037927936, (1144879 : ℚ) / 1152921504606846976⟩, ⟨(-131663 : ℚ) / 144115188075855872, (1053305 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-863352980527 : ℚ) / 1152921504606846976, (-833943142429 : ℚ) / 1152921504606846976⟩, ⟨(-463171049029 : ℚ) / 288230376151711744, (-1745282851585 : ℚ) / 1152921504606846976⟩, ⟨(-1184648571 : ℚ) / 576460752303423488, (237469811577 : ℚ) / 1152921504606846976⟩], ![⟨(-187526921028763 : ℚ) / 576460752303423488, (-186108474854265 : ℚ) / 576460752303423488⟩, ⟨(68476868382671 : ℚ) / 576460752303423488, (183392912321961 : ℚ) / 1152921504606846976⟩, ⟨(-6997284956725 : ℚ) / 576460752303423488, (169082758237 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg7Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
