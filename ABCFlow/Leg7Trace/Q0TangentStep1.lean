/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Trace.Q0TangentStep0
import ABCFlow.Leg7Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-3175 : ℚ) / 288230376151711744, (3175 : ℚ) / 288230376151711744⟩, ⟨(-12613 : ℚ) / 1152921504606846976, (12613 : ℚ) / 1152921504606846976⟩, ⟨(-5585 : ℚ) / 576460752303423488, (11169 : ℚ) / 1152921504606846976⟩], ![⟨(-2739479 : ℚ) / 1152921504606846976, (342435 : ℚ) / 144115188075855872⟩, ⟨(-2724067 : ℚ) / 1152921504606846976, (2724069 : ℚ) / 1152921504606846976⟩, ⟨(-150749 : ℚ) / 72057594037927936, (150749 : ℚ) / 72057594037927936⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-837071231289 : ℚ) / 1152921504606846976, (-812724697529 : ℚ) / 1152921504606846976⟩, ⟨(-243881127795 : ℚ) / 144115188075855872, (-115227956131 : ℚ) / 72057594037927936⟩, ⟨(114802598789 : ℚ) / 576460752303423488, (466990100079 : ℚ) / 1152921504606846976⟩], ![⟨(-188482211913097 : ℚ) / 576460752303423488, (-187072071963187 : ℚ) / 576460752303423488⟩, ⟨(44688527274201 : ℚ) / 576460752303423488, (17134420574489 : ℚ) / 144115188075855872⟩, ⟨(-14004215683743 : ℚ) / 576460752303423488, (-6904656462823 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg7Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
