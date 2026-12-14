/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.N0ReturnTrace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4991 : ℚ) / 1152921504606846976, (4991 : ℚ) / 1152921504606846976⟩, ⟨(-5343 : ℚ) / 1152921504606846976, (5343 : ℚ) / 1152921504606846976⟩, ⟨(-77 : ℚ) / 18014398509481984, (77 : ℚ) / 18014398509481984⟩], ![⟨(-541055 : ℚ) / 576460752303423488, (1082111 : ℚ) / 1152921504606846976⟩, ⟨(-1158327 : ℚ) / 1152921504606846976, (144791 : ℚ) / 144115188075855872⟩, ⟨(-534117 : ℚ) / 576460752303423488, (1068233 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-416766828025 : ℚ) / 576460752303423488, (-401054035137 : ℚ) / 576460752303423488⟩, ⟨(-1825855623265 : ℚ) / 1152921504606846976, (-1722572790787 : ℚ) / 1152921504606846976⟩, ⟨(-152499061 : ℚ) / 72057594037927936, (1841578189 : ℚ) / 9007199254740992⟩], ![⟨(-47104575388113 : ℚ) / 144115188075855872, (-373840419062973 : ℚ) / 1152921504606846976⟩, ⟨(66783710423003 : ℚ) / 576460752303423488, (180088574959623 : ℚ) / 1152921504606846976⟩, ⟨(-12601503910183 : ℚ) / 1152921504606846976, (89923872919 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.N0ReturnTrace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
