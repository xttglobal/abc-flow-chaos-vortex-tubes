/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg3Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4311 : ℚ) / 1152921504606846976, (539 : ℚ) / 144115188075855872⟩, ⟨(-577 : ℚ) / 144115188075855872, (4615 : ℚ) / 1152921504606846976⟩, ⟨(-133 : ℚ) / 36028797018963968, (4257 : ℚ) / 1152921504606846976⟩], ![⟨(-269807 : ℚ) / 288230376151711744, (269807 : ℚ) / 288230376151711744⟩, ⟨(-288803 : ℚ) / 288230376151711744, (1155213 : ℚ) / 1152921504606846976⟩, ⟨(-1065391 : ℚ) / 1152921504606846976, (66587 : ℚ) / 72057594037927936⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-90287519477 : ℚ) / 144115188075855872, (-347525155185 : ℚ) / 576460752303423488⟩, ⟨(-1581078313435 : ℚ) / 1152921504606846976, (-1491584322683 : ℚ) / 1152921504606846976⟩, ⟨(-2114956023 : ℚ) / 1152921504606846976, (102072271009 : ℚ) / 576460752303423488⟩], ![⟨(-376790032746757 : ℚ) / 1152921504606846976, (-93446938472883 : ℚ) / 288230376151711744⟩, ⟨(66842121421605 : ℚ) / 576460752303423488, (180197405532913 : ℚ) / 1152921504606846976⟩, ⟨(-12604454479303 : ℚ) / 1152921504606846976, (90105317125 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg3Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
