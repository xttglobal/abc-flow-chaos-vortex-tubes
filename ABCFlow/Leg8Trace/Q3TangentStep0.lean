/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg8Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-5307 : ℚ) / 1152921504606846976, (1327 : ℚ) / 288230376151711744⟩, ⟨(-2841 : ℚ) / 576460752303423488, (5683 : ℚ) / 1152921504606846976⟩, ⟨(-5239 : ℚ) / 1152921504606846976, (5239 : ℚ) / 1152921504606846976⟩], ![⟨(-1081923 : ℚ) / 1152921504606846976, (270481 : ℚ) / 288230376151711744⟩, ⟨(-289595 : ℚ) / 288230376151711744, (1158381 : ℚ) / 1152921504606846976⟩, ⟨(-1068015 : ℚ) / 1152921504606846976, (534007 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-887856356937 : ℚ) / 1152921504606846976, (-427356048081 : ℚ) / 576460752303423488⟩, ⟨(-1941320150909 : ℚ) / 1152921504606846976, (-1831257775035 : ℚ) / 1152921504606846976⟩, ⟨(-1291356331 : ℚ) / 576460752303423488, (250442857213 : ℚ) / 1152921504606846976⟩], ![⟨(-376677463538821 : ℚ) / 1152921504606846976, (-93424520000055 : ℚ) / 288230376151711744⟩, ⟨(133863789069567 : ℚ) / 1152921504606846976, (90190374701207 : ℚ) / 576460752303423488⟩, ⟨(-12740013315079 : ℚ) / 1152921504606846976, (44678255673 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg8Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
