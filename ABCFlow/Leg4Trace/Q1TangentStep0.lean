/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg4Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-2017 : ℚ) / 576460752303423488, (2017 : ℚ) / 576460752303423488⟩, ⟨(-2159 : ℚ) / 576460752303423488, (2159 : ℚ) / 576460752303423488⟩, ⟨(-249 : ℚ) / 72057594037927936, (3983 : ℚ) / 1152921504606846976⟩], ![⟨(-1074029 : ℚ) / 1152921504606846976, (537015 : ℚ) / 576460752303423488⟩, ⟨(-1149659 : ℚ) / 1152921504606846976, (574829 : ℚ) / 576460752303423488⟩, ⟨(-132531 : ℚ) / 144115188075855872, (1060247 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-683056123053 : ℚ) / 1152921504606846976, (-82173401453 : ℚ) / 144115188075855872⟩, ⟨(-742522930847 : ℚ) / 576460752303423488, (-1400418427679 : ℚ) / 1152921504606846976⟩, ⟨(-996668573 : ℚ) / 576460752303423488, (23971429785 : ℚ) / 144115188075855872⟩], ![⟨(-188152537802531 : ℚ) / 576460752303423488, (-93318067824837 : ℚ) / 288230376151711744⟩, ⟨(67402267467027 : ℚ) / 576460752303423488, (22657021000409 : ℚ) / 144115188075855872⟩, ⟨(-12755653290761 : ℚ) / 1152921504606846976, (181914609641 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg4Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
