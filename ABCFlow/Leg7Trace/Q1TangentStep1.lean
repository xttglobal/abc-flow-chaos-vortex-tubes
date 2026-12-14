/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Trace.Q1TangentStep0
import ABCFlow.Leg7Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-6351 : ℚ) / 576460752303423488, (12701 : ℚ) / 1152921504606846976⟩, ⟨(-12613 : ℚ) / 1152921504606846976, (3153 : ℚ) / 288230376151711744⟩, ⟨(-349 : ℚ) / 36028797018963968, (349 : ℚ) / 36028797018963968⟩], ![⟨(-1369695 : ℚ) / 576460752303423488, (2739389 : ℚ) / 1152921504606846976⟩, ⟨(-1362033 : ℚ) / 576460752303423488, (85127 : ℚ) / 36028797018963968⟩, ⟨(-2411997 : ℚ) / 1152921504606846976, (2411997 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-837085696333 : ℚ) / 1152921504606846976, (-406373870013 : ℚ) / 576460752303423488⟩, ⟨(-975527782367 : ℚ) / 576460752303423488, (-460912630727 : ℚ) / 288230376151711744⟩, ⟨(57397860583 : ℚ) / 288230376151711744, (233481273843 : ℚ) / 576460752303423488⟩], ![⟨(-376960585094587 : ℚ) / 1152921504606846976, (-374142120943329 : ℚ) / 1152921504606846976⟩, ⟨(89376336778225 : ℚ) / 1152921504606846976, (1070894192997 : ℚ) / 9007199254740992⟩, ⟨(-14011915094257 : ℚ) / 576460752303423488, (-6908495283515 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg7Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
