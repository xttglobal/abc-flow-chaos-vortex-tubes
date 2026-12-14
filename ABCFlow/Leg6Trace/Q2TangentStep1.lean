/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Trace.Q2TangentStep0
import ABCFlow.Leg6Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-9273 : ℚ) / 1152921504606846976, (1159 : ℚ) / 144115188075855872⟩, ⟨(-4817 : ℚ) / 576460752303423488, (9633 : ℚ) / 1152921504606846976⟩, ⟨(-8411 : ℚ) / 1152921504606846976, (2103 : ℚ) / 288230376151711744⟩], ![⟨(-10047 : ℚ) / 144115188075855872, (80377 : ℚ) / 1152921504606846976⟩, ⟨(-5227 : ℚ) / 72057594037927936, (83633 : ℚ) / 1152921504606846976⟩, ⟨(-73175 : ℚ) / 1152921504606846976, (73175 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-12346892774357 : ℚ) / 1152921504606846976, (-12285501486363 : ℚ) / 1152921504606846976⟩, ⟨(-691047001311 : ℚ) / 288230376151711744, (-318588490861 : ℚ) / 288230376151711744⟩, ⟨(294551766719 : ℚ) / 1152921504606846976, (609844831761 : ℚ) / 1152921504606846976⟩], ![⟨(-1220005140387 : ℚ) / 576460752303423488, (-28155746907 : ℚ) / 144115188075855872⟩, ⟨(103915102721575 : ℚ) / 1152921504606846976, (52121861338745 : ℚ) / 576460752303423488⟩, ⟨(12919942800099 : ℚ) / 1152921504606846976, (1624067116883 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg6Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
