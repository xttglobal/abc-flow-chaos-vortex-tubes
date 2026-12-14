/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg8Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-5309 : ℚ) / 1152921504606846976, (5309 : ℚ) / 1152921504606846976⟩, ⟨(-2841 : ℚ) / 576460752303423488, (5681 : ℚ) / 1152921504606846976⟩, ⟨(-655 : ℚ) / 144115188075855872, (655 : ℚ) / 144115188075855872⟩], ![⟨(-1081969 : ℚ) / 1152921504606846976, (1081969 : ℚ) / 1152921504606846976⟩, ⟨(-579185 : ℚ) / 576460752303423488, (1158371 : ℚ) / 1152921504606846976⟩, ⟨(-1068067 : ℚ) / 1152921504606846976, (267017 : ℚ) / 288230376151711744⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-221966207477 : ℚ) / 288230376151711744, (-854659043247 : ℚ) / 1152921504606846976⟩, ⟨(-1941308926237 : ℚ) / 1152921504606846976, (-1831257899979 : ℚ) / 1152921504606846976⟩, ⟨(-1292738693 : ℚ) / 576460752303423488, (250488762827 : ℚ) / 1152921504606846976⟩], ![⟨(-376682711155633 : ℚ) / 1152921504606846976, (-373698300682661 : ℚ) / 1152921504606846976⟩, ⟨(133866869575283 : ℚ) / 1152921504606846976, (180380783215219 : ℚ) / 1152921504606846976⟩, ⟨(-6358597150803 : ℚ) / 576460752303423488, (89520454643 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg8Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
