/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg2Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-2319 : ℚ) / 576460752303423488, (2319 : ℚ) / 576460752303423488⟩, ⟨(-4965 : ℚ) / 1152921504606846976, (4965 : ℚ) / 1152921504606846976⟩, ⟨(-1145 : ℚ) / 288230376151711744, (1145 : ℚ) / 288230376151711744⟩], ![⟨(-540431 : ℚ) / 576460752303423488, (1080861 : ℚ) / 1152921504606846976⟩, ⟨(-1156959 : ℚ) / 1152921504606846976, (578479 : ℚ) / 576460752303423488⟩, ⟨(-1067003 : ℚ) / 1152921504606846976, (266751 : ℚ) / 288230376151711744⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-775457513881 : ℚ) / 1152921504606846976, (-186547529447 : ℚ) / 288230376151711744⟩, ⟨(-1698657438753 : ℚ) / 1152921504606846976, (-1602576670883 : ℚ) / 1152921504606846976⟩, ⟨(-2271419959 : ℚ) / 1152921504606846976, (109661427027 : ℚ) / 576460752303423488⟩], ![⟨(-376841000906377 : ℚ) / 1152921504606846976, (-373841931693903 : ℚ) / 1152921504606846976⟩, ⟨(66783025545653 : ℚ) / 576460752303423488, (45021420331265 : ℚ) / 288230376151711744⟩, ⟨(-12588507894553 : ℚ) / 1152921504606846976, (45008255157 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg2Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
