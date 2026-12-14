/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg4Trace.Q0Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4035 : ℚ) / 1152921504606846976, (4035 : ℚ) / 1152921504606846976⟩, ⟨(-2159 : ℚ) / 576460752303423488, (2159 : ℚ) / 576460752303423488⟩, ⟨(-3983 : ℚ) / 1152921504606846976, (3983 : ℚ) / 1152921504606846976⟩], ![⟨(-268511 : ℚ) / 288230376151711744, (1074045 : ℚ) / 1152921504606846976⟩, ⟨(-1149655 : ℚ) / 1152921504606846976, (143707 : ℚ) / 144115188075855872⟩, ⟨(-132533 : ℚ) / 144115188075855872, (1060265 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-683058279455 : ℚ) / 1152921504606846976, (-657373625051 : ℚ) / 1152921504606846976⟩, ⟨(-1485042959385 : ℚ) / 1152921504606846976, (-700209229785 : ℚ) / 576460752303423488⟩, ⟨(-62313935 : ℚ) / 36028797018963968, (95891584577 : ℚ) / 576460752303423488⟩], ![⟨(-94076710373287 : ℚ) / 288230376151711744, (-373272342461459 : ℚ) / 1152921504606846976⟩, ⟨(67402786876599 : ℚ) / 576460752303423488, (45314044804915 : ℚ) / 288230376151711744⟩, ⟨(-12748061964803 : ℚ) / 1152921504606846976, (182024948827 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg4Trace.Q0.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
