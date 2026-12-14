/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg2Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4639 : ℚ) / 1152921504606846976, (4639 : ℚ) / 1152921504606846976⟩, ⟨(-4965 : ℚ) / 1152921504606846976, (4965 : ℚ) / 1152921504606846976⟩, ⟨(-4579 : ℚ) / 1152921504606846976, (4579 : ℚ) / 1152921504606846976⟩], ![⟨(-540423 : ℚ) / 576460752303423488, (1080847 : ℚ) / 1152921504606846976⟩, ⟨(-1156961 : ℚ) / 1152921504606846976, (36155 : ℚ) / 36028797018963968⟩, ⟨(-1066985 : ℚ) / 1152921504606846976, (533493 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-775455042665 : ℚ) / 1152921504606846976, (-746205566343 : ℚ) / 1152921504606846976⟩, ⟨(-424665184763 : ℚ) / 288230376151711744, (-400644158331 : ℚ) / 288230376151711744⟩, ⟨(-141913477 : ℚ) / 72057594037927936, (219309507159 : ℚ) / 1152921504606846976⟩], ![⟨(-376839257648497 : ℚ) / 1152921504606846976, (-186920928446531 : ℚ) / 576460752303423488⟩, ⟨(33391251840617 : ℚ) / 288230376151711744, (90042835050337 : ℚ) / 576460752303423488⟩, ⟨(-1574514736437 : ℚ) / 144115188075855872, (89962049115 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg2Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
