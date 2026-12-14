/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.N0ReturnTrace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-39 : ℚ) / 9007199254740992, (4991 : ℚ) / 1152921504606846976⟩, ⟨(-2671 : ℚ) / 576460752303423488, (2671 : ℚ) / 576460752303423488⟩, ⟨(-77 : ℚ) / 18014398509481984, (77 : ℚ) / 18014398509481984⟩], ![⟨(-541071 : ℚ) / 576460752303423488, (270535 : ℚ) / 288230376151711744⟩, ⟨(-1158323 : ℚ) / 1152921504606846976, (579161 : ℚ) / 576460752303423488⟩, ⟨(-1068267 : ℚ) / 1152921504606846976, (267067 : ℚ) / 288230376151711744⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-416769484287 : ℚ) / 576460752303423488, (-802074859061 : ℚ) / 1152921504606846976⟩, ⟨(-912924264569 : ℚ) / 576460752303423488, (-1722572871497 : ℚ) / 1152921504606846976⟩, ⟨(-610428533 : ℚ) / 288230376151711744, (235750702011 : ℚ) / 1152921504606846976⟩], ![⟨(-188420044870981 : ℚ) / 576460752303423488, (-373840568636557 : ℚ) / 1152921504606846976⟩, ⟨(133569507896395 : ℚ) / 1152921504606846976, (90044298705133 : ℚ) / 576460752303423488⟩, ⟨(-12586284006231 : ℚ) / 1152921504606846976, (180065597745 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.N0ReturnTrace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
