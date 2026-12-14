/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Trace.Q3TangentStep0
import ABCFlow.Leg2Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-11765 : ℚ) / 1152921504606846976, (11765 : ℚ) / 1152921504606846976⟩, ⟨(-2909 : ℚ) / 288230376151711744, (11635 : ℚ) / 1152921504606846976⟩, ⟨(-10293 : ℚ) / 1152921504606846976, (10293 : ℚ) / 1152921504606846976⟩], ![⟨(-2779439 : ℚ) / 1152921504606846976, (173715 : ℚ) / 72057594037927936⟩, ⟨(-2753039 : ℚ) / 1152921504606846976, (1376519 : ℚ) / 576460752303423488⟩, ⟨(-152217 : ℚ) / 72057594037927936, (2435473 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-187350145025 : ℚ) / 288230376151711744, (-363064573023 : ℚ) / 576460752303423488⟩, ⟨(-1786402373757 : ℚ) / 1152921504606846976, (-1690369211251 : ℚ) / 1152921504606846976⟩, ⟨(211959664931 : ℚ) / 1152921504606846976, (215506007167 : ℚ) / 576460752303423488⟩], ![⟨(-378955022681303 : ℚ) / 1152921504606846976, (-375954632099563 : ℚ) / 1152921504606846976⟩, ⟨(85803054014183 : ℚ) / 1152921504606846976, (133695130718627 : ℚ) / 1152921504606846976⟩, ⟨(-25231574956179 : ℚ) / 1152921504606846976, (-12415359722889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg2Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
