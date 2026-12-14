/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Trace.Q1TangentStep0
import ABCFlow.Leg6Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-9273 : ℚ) / 1152921504606846976, (9273 : ℚ) / 1152921504606846976⟩, ⟨(-9633 : ℚ) / 1152921504606846976, (301 : ℚ) / 36028797018963968⟩, ⟨(-2103 : ℚ) / 288230376151711744, (2103 : ℚ) / 288230376151711744⟩], ![⟨(-80377 : ℚ) / 1152921504606846976, (10047 : ℚ) / 144115188075855872⟩, ⟨(-5227 : ℚ) / 72057594037927936, (83633 : ℚ) / 1152921504606846976⟩, ⟨(-36587 : ℚ) / 576460752303423488, (73175 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-12346907406043 : ℚ) / 1152921504606846976, (-12285504639441 : ℚ) / 1152921504606846976⟩, ⟨(-1382094412381 : ℚ) / 576460752303423488, (-637177418579 : ℚ) / 576460752303423488⟩, ⟨(73638110981 : ℚ) / 288230376151711744, (304922130291 : ℚ) / 576460752303423488⟩], ![⟨(-2438850757877 : ℚ) / 1152921504606846976, (-112333200031 : ℚ) / 576460752303423488⟩, ⟨(103915134748137 : ℚ) / 1152921504606846976, (52121918073995 : ℚ) / 576460752303423488⟩, ⟨(12919977303963 : ℚ) / 1152921504606846976, (25985070203221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg6Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
