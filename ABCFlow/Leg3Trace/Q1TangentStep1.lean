/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Trace.Q1TangentStep0
import ABCFlow.Leg3Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-5467 : ℚ) / 576460752303423488, (10935 : ℚ) / 1152921504606846976⟩, ⟨(-169 : ℚ) / 18014398509481984, (169 : ℚ) / 18014398509481984⟩, ⟨(-9567 : ℚ) / 1152921504606846976, (9567 : ℚ) / 1152921504606846976⟩], ![⟨(-1387765 : ℚ) / 576460752303423488, (2775531 : ℚ) / 1152921504606846976⟩, ⟨(-1374513 : ℚ) / 576460752303423488, (1374513 : ℚ) / 576460752303423488⟩, ⟨(-1215945 : ℚ) / 576460752303423488, (2431891 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-349006995329 : ℚ) / 576460752303423488, (-169081963573 : ℚ) / 288230376151711744⟩, ⟨(-1662801051201 : ℚ) / 1152921504606846976, (-786678483831 : ℚ) / 576460752303423488⟩, ⟨(197311486297 : ℚ) / 1152921504606846976, (200613371457 : ℚ) / 576460752303423488⟩], ![⟨(-189456760437269 : ℚ) / 576460752303423488, (-375907219178745 : ℚ) / 1152921504606846976⟩, ⟨(2685279412919 : ℚ) / 36028797018963968, (66907623990669 : ℚ) / 576460752303423488⟩, ⟨(-12615748952497 : ℚ) / 576460752303423488, (-3103924091489 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg3Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
