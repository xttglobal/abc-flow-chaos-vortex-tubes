/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Trace.Q2TangentStep0
import ABCFlow.Leg2Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-2941 : ℚ) / 288230376151711744, (2941 : ℚ) / 288230376151711744⟩, ⟨(-5817 : ℚ) / 576460752303423488, (5817 : ℚ) / 576460752303423488⟩, ⟨(-10293 : ℚ) / 1152921504606846976, (10293 : ℚ) / 1152921504606846976⟩], ![⟨(-1389763 : ℚ) / 576460752303423488, (2779527 : ℚ) / 1152921504606846976⟩, ⟨(-172065 : ℚ) / 72057594037927936, (2753039 : ℚ) / 1152921504606846976⟩, ⟨(-1217727 : ℚ) / 576460752303423488, (2435455 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-93673449961 : ℚ) / 144115188075855872, (-181527147261 : ℚ) / 288230376151711744⟩, ⟨(-1786395897303 : ℚ) / 1152921504606846976, (-211295754021 : ℚ) / 144115188075855872⟩, ⟨(105985946905 : ℚ) / 576460752303423488, (53879557525 : ℚ) / 144115188075855872⟩], ![⟨(-189479384104807 : ℚ) / 576460752303423488, (-187978308111103 : ℚ) / 576460752303423488⟩, ⟨(42902055312589 : ℚ) / 576460752303423488, (16712025434921 : ℚ) / 144115188075855872⟩, ⟨(-6304021739225 : ℚ) / 288230376151711744, (-12407640763983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg2Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
