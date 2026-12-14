/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Trace.Q3TangentStep0
import ABCFlow.Leg3Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-1367 : ℚ) / 144115188075855872, (10937 : ℚ) / 1152921504606846976⟩, ⟨(-169 : ℚ) / 18014398509481984, (169 : ℚ) / 18014398509481984⟩, ⟨(-9567 : ℚ) / 1152921504606846976, (4783 : ℚ) / 576460752303423488⟩], ![⟨(-1387677 : ℚ) / 576460752303423488, (2775353 : ℚ) / 1152921504606846976⟩, ⟨(-2749023 : ℚ) / 1152921504606846976, (1374511 : ℚ) / 576460752303423488⟩, ⟨(-2431923 : ℚ) / 1152921504606846976, (2431923 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-698038171687 : ℚ) / 1152921504606846976, (-338183078981 : ℚ) / 576460752303423488⟩, ⟨(-831406559389 : ℚ) / 576460752303423488, (-98335180733 : ℚ) / 72057594037927936⟩, ⟨(197288712531 : ℚ) / 1152921504606846976, (401181216065 : ℚ) / 1152921504606846976⟩], ![⟨(-189453011640995 : ℚ) / 576460752303423488, (-187951624026661 : ℚ) / 576460752303423488⟩, ⟨(85926827733873 : ℚ) / 1152921504606846976, (133813102391489 : ℚ) / 1152921504606846976⟩, ⟨(-3157808435425 : ℚ) / 144115188075855872, (-6215565454891 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg3Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
