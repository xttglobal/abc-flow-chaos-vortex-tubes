/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.N0ReturnTrace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4991 : ℚ) / 1152921504606846976, (4991 : ℚ) / 1152921504606846976⟩, ⟨(-2671 : ℚ) / 576460752303423488, (5343 : ℚ) / 1152921504606846976⟩, ⟨(-4927 : ℚ) / 1152921504606846976, (4927 : ℚ) / 1152921504606846976⟩], ![⟨(-541063 : ℚ) / 576460752303423488, (1082127 : ℚ) / 1152921504606846976⟩, ⟨(-1158325 : ℚ) / 1152921504606846976, (289581 : ℚ) / 288230376151711744⟩, ⟨(-1068251 : ℚ) / 1152921504606846976, (534125 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-833536312367 : ℚ) / 1152921504606846976, (-200522866145 : ℚ) / 288230376151711744⟩, ⟨(-57057877423 : ℚ) / 36028797018963968, (-430643207777 : ℚ) / 288230376151711744⟩, ⟨(-610212393 : ℚ) / 288230376151711744, (235736356041 : ℚ) / 1152921504606846976⟩], ![⟨(-188419173216015 : ℚ) / 576460752303423488, (-373840493838049 : ℚ) / 1152921504606846976⟩, ⟨(133568463749013 : ℚ) / 1152921504606846976, (90044293093423 : ℚ) / 576460752303423488⟩, ⟨(-12593893904095 : ℚ) / 1152921504606846976, (1405911503 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.N0ReturnTrace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
