/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Trace.Q1TangentStep0
import ABCFlow.Leg2Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-11765 : ℚ) / 1152921504606846976, (11765 : ℚ) / 1152921504606846976⟩, ⟨(-11635 : ℚ) / 1152921504606846976, (11635 : ℚ) / 1152921504606846976⟩, ⟨(-5147 : ℚ) / 576460752303423488, (5147 : ℚ) / 576460752303423488⟩], ![⟨(-2779615 : ℚ) / 1152921504606846976, (2779613 : ℚ) / 1152921504606846976⟩, ⟨(-1376521 : ℚ) / 576460752303423488, (2753041 : ℚ) / 1152921504606846976⟩, ⟨(-2435437 : ℚ) / 1152921504606846976, (1217719 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-93671827417 : ℚ) / 144115188075855872, (-363044016029 : ℚ) / 576460752303423488⟩, ⟨(-111649338505 : ℚ) / 72057594037927936, (-1690362850787 : ℚ) / 1152921504606846976⟩, ⟨(211984121097 : ℚ) / 1152921504606846976, (431060902697 : ℚ) / 1152921504606846976⟩], ![⟨(-378962513773359 : ℚ) / 1152921504606846976, (-375958600376953 : ℚ) / 1152921504606846976⟩, ⟨(42902584888959 : ℚ) / 576460752303423488, (66848638736059 : ℚ) / 576460752303423488⟩, ⟨(-25200599090417 : ℚ) / 1152921504606846976, (-6199960957379 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg2Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
