/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState56
import ABCFlow.Leg4Data.Q1TangentState55
import ABCFlow.Leg4Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(81194794179535 : ℚ) / 288230376151711744, (375749022118011 : ℚ) / 1152921504606846976⟩, ⟨(-158346642654315 : ℚ) / 576460752303423488, (-268922318289851 : ℚ) / 1152921504606846976⟩, ⟨(62372072350483 : ℚ) / 288230376151711744, (290925205226957 : ℚ) / 1152921504606846976⟩], ![⟨(3398946562161 : ℚ) / 2251799813685248, (2025466195988525 : ℚ) / 1152921504606846976⟩, ⟨(-1062989308541843 : ℚ) / 576460752303423488, (-233406199631131 : ℚ) / 144115188075855872⟩, ⟨(1163251212515619 : ℚ) / 1152921504606846976, (1435906259723955 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg4Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
