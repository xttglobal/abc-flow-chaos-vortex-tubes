/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Trace.Q2TangentStep0
import ABCFlow.Leg4Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-5119 : ℚ) / 576460752303423488, (2559 : ℚ) / 288230376151711744⟩, ⟨(-2531 : ℚ) / 288230376151711744, (2531 : ℚ) / 288230376151711744⟩, ⟨(-8957 : ℚ) / 1152921504606846976, (2239 : ℚ) / 288230376151711744⟩], ![⟨(-2762443 : ℚ) / 1152921504606846976, (2762445 : ℚ) / 1152921504606846976⟩, ⟨(-2736345 : ℚ) / 1152921504606846976, (1368173 : ℚ) / 576460752303423488⟩, ⟨(-2420733 : ℚ) / 1152921504606846976, (1210367 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-82522408349 : ℚ) / 144115188075855872, (-639714596357 : ℚ) / 1152921504606846976⟩, ⟨(-390594145749 : ℚ) / 288230376151711744, (-738894113337 : ℚ) / 576460752303423488⟩, ⟨(185321954599 : ℚ) / 1152921504606846976, (376865342669 : ℚ) / 1152921504606846976⟩], ![⟨(-94610899027867 : ℚ) / 288230376151711744, (-375416308136033 : ℚ) / 1152921504606846976⟩, ⟨(43550647346755 : ℚ) / 576460752303423488, (134932384317879 : ℚ) / 1152921504606846976⟩, ⟨(-12769949810399 : ℚ) / 576460752303423488, (-1571614341747 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg4Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
