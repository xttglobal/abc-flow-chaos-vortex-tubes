/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState59
import ABCFlow.Leg3Data.Q1TangentState58
import ABCFlow.Leg3Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(242738464359891 : ℚ) / 576460752303423488, (134591644312573 : ℚ) / 288230376151711744⟩, ⟨(-59985763105641 : ℚ) / 144115188075855872, (-213488042612345 : ℚ) / 576460752303423488⟩, ⟨(374522830048381 : ℚ) / 1152921504606846976, (208426260114903 : ℚ) / 576460752303423488⟩], ![⟨(1503952715032409 : ℚ) / 576460752303423488, (3348290092744321 : ℚ) / 1152921504606846976⟩, ⟨(-426808120860511 : ℚ) / 144115188075855872, (-3078496055118725 : ℚ) / 1152921504606846976⟩, ⟨(2321293628845017 : ℚ) / 1152921504606846976, (2643198541092645 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg3Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
