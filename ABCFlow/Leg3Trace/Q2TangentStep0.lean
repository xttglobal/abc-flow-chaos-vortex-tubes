/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg3Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-539 : ℚ) / 144115188075855872, (4313 : ℚ) / 1152921504606846976⟩, ⟨(-4617 : ℚ) / 1152921504606846976, (577 : ℚ) / 144115188075855872⟩, ⟨(-4257 : ℚ) / 1152921504606846976, (4255 : ℚ) / 1152921504606846976⟩], ![⟨(-539607 : ℚ) / 576460752303423488, (539607 : ℚ) / 576460752303423488⟩, ⟨(-577607 : ℚ) / 576460752303423488, (577607 : ℚ) / 576460752303423488⟩, ⟨(-266343 : ℚ) / 288230376151711744, (266343 : ℚ) / 288230376151711744⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-722297856053 : ℚ) / 1152921504606846976, (-347532348909 : ℚ) / 576460752303423488⟩, ⟨(-1581081386803 : ℚ) / 1152921504606846976, (-745792143913 : ℚ) / 576460752303423488⟩, ⟨(-132137925 : ℚ) / 72057594037927936, (51033028119 : ℚ) / 288230376151711744⟩], ![⟨(-376788287333311 : ℚ) / 1152921504606846976, (-373787679440473 : ℚ) / 1152921504606846976⟩, ⟨(133683199699467 : ℚ) / 1152921504606846976, (180197394309149 : ℚ) / 1152921504606846976⟩, ⟨(-1576507838523 : ℚ) / 144115188075855872, (90050788347 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg3Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
