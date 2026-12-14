/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Trace.Q1TangentStep0
import ABCFlow.Leg4Trace.Q1Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-2559 : ℚ) / 288230376151711744, (10235 : ℚ) / 1152921504606846976⟩, ⟨(-10125 : ℚ) / 1152921504606846976, (5063 : ℚ) / 576460752303423488⟩, ⟨(-8957 : ℚ) / 1152921504606846976, (4479 : ℚ) / 576460752303423488⟩], ![⟨(-2762531 : ℚ) / 1152921504606846976, (2762533 : ℚ) / 1152921504606846976⟩, ⟨(-2736349 : ℚ) / 1152921504606846976, (2736347 : ℚ) / 1152921504606846976⟩, ⟨(-2420717 : ℚ) / 1152921504606846976, (2420715 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-330083916969 : ℚ) / 576460752303423488, (-639696449591 : ℚ) / 1152921504606846976⟩, ⟨(-390592720833 : ℚ) / 288230376151711744, (-1477785426357 : ℚ) / 1152921504606846976⟩, ⟨(185332695475 : ℚ) / 1152921504606846976, (188443410951 : ℚ) / 576460752303423488⟩], ![⟨(-378447375861881 : ℚ) / 1152921504606846976, (-187709153638829 : ℚ) / 576460752303423488⟩, ⟨(87102341833559 : ℚ) / 1152921504606846976, (134933452201073 : ℚ) / 1152921504606846976⟩, ⟨(-25524444755189 : ℚ) / 1152921504606846976, (-12565213026839 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg4Trace.Q1.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
