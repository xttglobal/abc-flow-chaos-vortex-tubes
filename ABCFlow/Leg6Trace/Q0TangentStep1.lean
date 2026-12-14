/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Trace.Q0TangentStep0
import ABCFlow.Leg6Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-4637 : ℚ) / 576460752303423488, (9273 : ℚ) / 1152921504606846976⟩, ⟨(-9635 : ℚ) / 1152921504606846976, (4817 : ℚ) / 576460752303423488⟩, ⟨(-8411 : ℚ) / 1152921504606846976, (8411 : ℚ) / 1152921504606846976⟩], ![⟨(-80377 : ℚ) / 1152921504606846976, (10047 : ℚ) / 144115188075855872⟩, ⟨(-5227 : ℚ) / 72057594037927936, (83633 : ℚ) / 1152921504606846976⟩, ⟨(-73175 : ℚ) / 1152921504606846976, (73173 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-6173461018869 : ℚ) / 576460752303423488, (-12285507792517 : ℚ) / 1152921504606846976⟩, ⟨(-1382094822225 : ℚ) / 576460752303423488, (-1274355711015 : ℚ) / 1152921504606846976⟩, ⟨(147276560545 : ℚ) / 576460752303423488, (304921844655 : ℚ) / 576460752303423488⟩], ![⟨(-609422806343 : ℚ) / 288230376151711744, (-112043410567 : ℚ) / 576460752303423488⟩, ⟨(103915166774757 : ℚ) / 1152921504606846976, (52121974809065 : ℚ) / 576460752303423488⟩, ⟨(6460005890719 : ℚ) / 576460752303423488, (12992533241585 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg6Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
