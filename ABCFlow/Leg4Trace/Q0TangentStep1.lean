/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Trace.Q0TangentStep0
import ABCFlow.Leg4Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-10237 : ℚ) / 1152921504606846976, (5119 : ℚ) / 576460752303423488⟩, ⟨(-5063 : ℚ) / 576460752303423488, (5063 : ℚ) / 576460752303423488⟩, ⟨(-4479 : ℚ) / 576460752303423488, (4479 : ℚ) / 576460752303423488⟩], ![⟨(-1381309 : ℚ) / 576460752303423488, (690655 : ℚ) / 288230376151711744⟩, ⟨(-2736349 : ℚ) / 1152921504606846976, (1368175 : ℚ) / 576460752303423488⟩, ⟨(-2420697 : ℚ) / 1152921504606846976, (2420699 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-660156401133 : ℚ) / 1152921504606846976, (-639678302849 : ℚ) / 1152921504606846976⟩, ⟨(-1562365179483 : ℚ) / 1152921504606846976, (-1477782624019 : ℚ) / 1152921504606846976⟩, ⟨(185343434953 : ℚ) / 1152921504606846976, (188454149077 : ℚ) / 576460752303423488⟩], ![⟨(-47306394455959 : ℚ) / 144115188075855872, (-375420306451369 : ℚ) / 1152921504606846976⟩, ⟨(5443961969083 : ℚ) / 72057594037927936, (33733630327769 : ℚ) / 288230376151711744⟩, ⟨(-25508990015141 : ℚ) / 1152921504606846976, (-6278755712789 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg4Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
