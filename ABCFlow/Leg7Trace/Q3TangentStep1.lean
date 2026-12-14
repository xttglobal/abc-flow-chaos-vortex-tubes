/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Trace.Q3TangentStep0
import ABCFlow.Leg7Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-12699 : ℚ) / 1152921504606846976, (3175 : ℚ) / 288230376151711744⟩, ⟨(-3153 : ℚ) / 288230376151711744, (3153 : ℚ) / 288230376151711744⟩, ⟨(-11169 : ℚ) / 1152921504606846976, (349 : ℚ) / 36028797018963968⟩], ![⟨(-2739209 : ℚ) / 1152921504606846976, (1369605 : ℚ) / 576460752303423488⟩, ⟨(-2724057 : ℚ) / 1152921504606846976, (1362029 : ℚ) / 576460752303423488⟩, ⟨(-1206013 : ℚ) / 576460752303423488, (1206013 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-837114626637 : ℚ) / 1152921504606846976, (-203198456287 : ℚ) / 288230376151711744⟩, ⟨(-1951068633581 : ℚ) / 1152921504606846976, (-57614280151 : ℚ) / 36028797018963968⟩, ⟨(114781963325 : ℚ) / 576460752303423488, (233453715947 : ℚ) / 576460752303423488⟩], ![⟨(-188476453866667 : ℚ) / 576460752303423488, (-187069037535989 : ℚ) / 576460752303423488⟩, ⟨(2792965899049 : ℚ) / 36028797018963968, (8567040286021 : ℚ) / 72057594037927936⟩, ⟨(-28054628025537 : ℚ) / 1152921504606846976, (-6916173036875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg7Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
