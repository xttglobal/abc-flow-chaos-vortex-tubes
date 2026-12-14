/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnTrace.Q2TangentStep0
import ABCFlow.N0ReturnTrace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-3165 : ℚ) / 288230376151711744, (3165 : ℚ) / 288230376151711744⟩, ⟨(-12521 : ℚ) / 1152921504606846976, (12521 : ℚ) / 1152921504606846976⟩, ⟨(-2769 : ℚ) / 288230376151711744, (2769 : ℚ) / 288230376151711744⟩], ![⟨(-2782655 : ℚ) / 1152921504606846976, (1391329 : ℚ) / 576460752303423488⟩, ⟨(-1378093 : ℚ) / 576460752303423488, (2756187 : ℚ) / 1152921504606846976⟩, ⟨(-609563 : ℚ) / 288230376151711744, (2438251 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-402763383819 : ℚ) / 576460752303423488, (-390255774787 : ℚ) / 576460752303423488⟩, ⟨(-1920164757675 : ℚ) / 1152921504606846976, (-908469993363 : ℚ) / 576460752303423488⟩, ⟨(227835892933 : ℚ) / 1152921504606846976, (115823889795 : ℚ) / 288230376151711744⟩], ![⟨(-378954743202937 : ℚ) / 1152921504606846976, (-46994229695731 : ℚ) / 144115188075855872⟩, ⟨(85806691744917 : ℚ) / 1152921504606846976, (33424648054279 : ℚ) / 288230376151711744⟩, ⟨(-788345069291 : ℚ) / 36028797018963968, (-12413099400885 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.N0ReturnTrace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
