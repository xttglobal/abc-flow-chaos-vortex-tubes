/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnTrace.Q1TangentStep0
import ABCFlow.N0ReturnTrace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-3165 : ℚ) / 288230376151711744, (3165 : ℚ) / 288230376151711744⟩, ⟨(-12521 : ℚ) / 1152921504606846976, (6261 : ℚ) / 576460752303423488⟩, ⟨(-11075 : ℚ) / 1152921504606846976, (11075 : ℚ) / 1152921504606846976⟩], ![⟨(-2782745 : ℚ) / 1152921504606846976, (1391373 : ℚ) / 576460752303423488⟩, ⟨(-2756189 : ℚ) / 1152921504606846976, (689047 : ℚ) / 288230376151711744⟩, ⟨(-1219117 : ℚ) / 576460752303423488, (2438233 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-805512815023 : ℚ) / 1152921504606846976, (-780489452747 : ℚ) / 1152921504606846976⟩, ⟨(-1920157794371 : ℚ) / 1152921504606846976, (-454234142169 : ℚ) / 288230376151711744⟩, ⟨(113924518591 : ℚ) / 576460752303423488, (57915229359 : ℚ) / 144115188075855872⟩], ![⟨(-94739622206999 : ℚ) / 288230376151711744, (-375955821736495 : ℚ) / 1152921504606846976⟩, ⟨(85807749209323 : ℚ) / 1152921504606846976, (133699665393201 : ℚ) / 1152921504606846976⟩, ⟨(-393930537131 : ℚ) / 18014398509481984, (-3101345134639 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.N0ReturnTrace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
