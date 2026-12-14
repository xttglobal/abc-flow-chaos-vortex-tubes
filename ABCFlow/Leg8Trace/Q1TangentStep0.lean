/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg8Trace.Q1Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-1327 : ℚ) / 288230376151711744, (5307 : ℚ) / 1152921504606846976⟩, ⟨(-2841 : ℚ) / 576460752303423488, (5683 : ℚ) / 1152921504606846976⟩, ⟨(-655 : ℚ) / 144115188075855872, (655 : ℚ) / 144115188075855872⟩], ![⟨(-1081953 : ℚ) / 1152921504606846976, (1081953 : ℚ) / 1152921504606846976⟩, ⟨(-579187 : ℚ) / 576460752303423488, (1158375 : ℚ) / 1152921504606846976⟩, ⟨(-1068049 : ℚ) / 1152921504606846976, (534025 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-221965501425 : ℚ) / 288230376151711744, (-854676727367 : ℚ) / 1152921504606846976⟩, ⟨(-1941312670635 : ℚ) / 1152921504606846976, (-1831257858259 : ℚ) / 1152921504606846976⟩, ⟨(-1292277925 : ℚ) / 576460752303423488, (250473462953 : ℚ) / 1152921504606846976⟩], ![⟨(-188340480983587 : ℚ) / 576460752303423488, (-46712278387313 : ℚ) / 144115188075855872⟩, ⟨(133865841496837 : ℚ) / 1152921504606846976, (180380771948045 : ℚ) / 1152921504606846976⟩, ⟨(-1590600066819 : ℚ) / 144115188075855872, (89465807469 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg8Trace.Q1.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
