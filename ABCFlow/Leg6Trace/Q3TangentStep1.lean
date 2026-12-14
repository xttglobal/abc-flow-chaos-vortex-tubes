/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Trace.Q3TangentStep0
import ABCFlow.Leg6Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-9273 : ℚ) / 1152921504606846976, (4637 : ℚ) / 576460752303423488⟩, ⟨(-9635 : ℚ) / 1152921504606846976, (2409 : ℚ) / 288230376151711744⟩, ⟨(-2103 : ℚ) / 288230376151711744, (2103 : ℚ) / 288230376151711744⟩], ![⟨(-10047 : ℚ) / 144115188075855872, (80377 : ℚ) / 1152921504606846976⟩, ⟨(-83633 : ℚ) / 1152921504606846976, (5227 : ℚ) / 72057594037927936⟩, ⟨(-73175 : ℚ) / 1152921504606846976, (73175 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-6173439071333 : ℚ) / 576460752303423488, (-12285498333297 : ℚ) / 1152921504606846976⟩, ⟨(-2764187185897 : ℚ) / 1152921504606846976, (-1274353089871 : ℚ) / 1152921504606846976⟩, ⟨(147275544733 : ℚ) / 576460752303423488, (76230675357 : ℚ) / 144115188075855872⟩], ![⟨(-1220584897033 : ℚ) / 576460752303423488, (-56456386677 : ℚ) / 288230376151711744⟩, ⟨(25978767673767 : ℚ) / 288230376151711744, (26060902301657 : ℚ) / 288230376151711744⟩, ⟨(1614988533731 : ℚ) / 144115188075855872, (25985077483887 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg6Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
