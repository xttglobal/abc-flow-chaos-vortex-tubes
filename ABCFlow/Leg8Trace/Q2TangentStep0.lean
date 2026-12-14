/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg8Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-1327 : ℚ) / 288230376151711744, (1327 : ℚ) / 288230376151711744⟩, ⟨(-2841 : ℚ) / 576460752303423488, (2841 : ℚ) / 576460752303423488⟩, ⟨(-655 : ℚ) / 144115188075855872, (5239 : ℚ) / 1152921504606846976⟩], ![⟨(-1081939 : ℚ) / 1152921504606846976, (270485 : ℚ) / 288230376151711744⟩, ⟨(-579189 : ℚ) / 576460752303423488, (1158377 : ℚ) / 1152921504606846976⟩, ⟨(-1043 : ℚ) / 1125899906842624, (1068031 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-887859181375 : ℚ) / 1152921504606846976, (-427347205837 : ℚ) / 576460752303423488⟩, ⟨(-1941316412193 : ℚ) / 1152921504606846976, (-1831257816611 : ℚ) / 1152921504606846976⟩, ⟨(-645908569 : ℚ) / 288230376151711744, (125229080541 : ℚ) / 576460752303423488⟩], ![⟨(-188339606380783 : ℚ) / 576460752303423488, (-186849076768847 : ℚ) / 576460752303423488⟩, ⟨(66932407330797 : ℚ) / 576460752303423488, (180380760677109 : ℚ) / 1152921504606846976⟩, ⟨(-12732406872441 : ℚ) / 1152921504606846976, (178822319405 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg8Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
