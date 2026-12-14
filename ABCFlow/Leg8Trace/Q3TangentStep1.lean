/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Trace.Q3TangentStep0
import ABCFlow.Leg8Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-3365 : ℚ) / 288230376151711744, (13461 : ℚ) / 1152921504606846976⟩, ⟨(-13319 : ℚ) / 1152921504606846976, (1665 : ℚ) / 144115188075855872⟩, ⟨(-5891 : ℚ) / 576460752303423488, (5891 : ℚ) / 576460752303423488⟩], ![⟨(-695387 : ℚ) / 288230376151711744, (1390775 : ℚ) / 576460752303423488⟩, ⟨(-2756207 : ℚ) / 1152921504606846976, (172263 : ℚ) / 72057594037927936⟩, ⟨(-304813 : ℚ) / 144115188075855872, (2438503 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-858311277261 : ℚ) / 1152921504606846976, (-831826847355 : ℚ) / 1152921504606846976⟩, ⟨(-2041848222451 : ℚ) / 1152921504606846976, (-1931841703265 : ℚ) / 1152921504606846976⟩, ⟨(60517925085 : ℚ) / 288230376151711744, (246126840189 : ℚ) / 576460752303423488⟩], ![⟨(-378773169651023 : ℚ) / 1152921504606846976, (-375791465819979 : ℚ) / 1152921504606846976⟩, ⟨(21529548918087 : ℚ) / 288230376151711744, (33498496735377 : ℚ) / 288230376151711744⟩, ⟨(-12752748166349 : ℚ) / 576460752303423488, (-3138186250199 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg8Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
