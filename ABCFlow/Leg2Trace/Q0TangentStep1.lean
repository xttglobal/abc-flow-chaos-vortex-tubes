/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Trace.Q0TangentStep0
import ABCFlow.Leg2Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-11767 : ℚ) / 1152921504606846976, (1471 : ℚ) / 144115188075855872⟩, ⟨(-2909 : ℚ) / 288230376151711744, (11635 : ℚ) / 1152921504606846976⟩, ⟨(-10293 : ℚ) / 1152921504606846976, (10293 : ℚ) / 1152921504606846976⟩], ![⟨(-2779701 : ℚ) / 1152921504606846976, (2779703 : ℚ) / 1152921504606846976⟩, ⟨(-2753043 : ℚ) / 1152921504606846976, (2753043 : ℚ) / 1152921504606846976⟩, ⟨(-2435421 : ℚ) / 1152921504606846976, (2435421 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-749361639053 : ℚ) / 1152921504606846976, (-726067475077 : ℚ) / 1152921504606846976⟩, ⟨(-893191465053 : ℚ) / 576460752303423488, (-1690359667097 : ℚ) / 1152921504606846976⟩, ⟨(105998173395 : ℚ) / 576460752303423488, (107771335457 : ℚ) / 288230376151711744⟩], ![⟨(-378966259372543 : ℚ) / 1152921504606846976, (-375960584563807 : ℚ) / 1152921504606846976⟩, ⟨(42903115736203 : ℚ) / 576460752303423488, (133698352696863 : ℚ) / 1152921504606846976⟩, ⟨(-25185111357115 : ℚ) / 1152921504606846976, (-3098050793853 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg2Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
