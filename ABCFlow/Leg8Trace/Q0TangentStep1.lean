/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Trace.Q0TangentStep0
import ABCFlow.Leg8Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-13463 : ℚ) / 1152921504606846976, (13463 : ℚ) / 1152921504606846976⟩, ⟨(-6659 : ℚ) / 576460752303423488, (13317 : ℚ) / 1152921504606846976⟩, ⟨(-11783 : ℚ) / 1152921504606846976, (11783 : ℚ) / 1152921504606846976⟩], ![⟨(-2781813 : ℚ) / 1152921504606846976, (2781813 : ℚ) / 1152921504606846976⟩, ⟨(-1378105 : ℚ) / 576460752303423488, (1378105 : ℚ) / 576460752303423488⟩, ⟨(-609613 : ℚ) / 288230376151711744, (609613 : ℚ) / 288230376151711744⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-214566671749 : ℚ) / 288230376151711744, (-415878096543 : ℚ) / 576460752303423488⟩, ⟨(-2041826169685 : ℚ) / 1152921504606846976, (-482957718607 : ℚ) / 288230376151711744⟩, ⟨(30264218477 : ℚ) / 144115188075855872, (246168875081 : ℚ) / 576460752303423488⟩], ![⟨(-189392215401047 : ℚ) / 576460752303423488, (-375797428376873 : ℚ) / 1152921504606846976⟩, ⟨(10765158732967 : ℚ) / 144115188075855872, (133997158728589 : ℚ) / 1152921504606846976⟩, ⟨(-25459054636853 : ℚ) / 1152921504606846976, (-12529598296879 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg8Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
