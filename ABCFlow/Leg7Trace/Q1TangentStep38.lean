/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState39
import ABCFlow.Leg7Data.Q1TangentState38
import ABCFlow.Leg7Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(27039356724785 : ℚ) / 1152921504606846976, (31380248371751 : ℚ) / 1152921504606846976⟩, ⟨(-8219360375133 : ℚ) / 576460752303423488, (-6757997246991 : ℚ) / 576460752303423488⟩, ⟨(18613704435549 : ℚ) / 1152921504606846976, (21432389734331 : ℚ) / 1152921504606846976⟩], ![⟨(116265335734261 : ℚ) / 1152921504606846976, (70000049486073 : ℚ) / 576460752303423488⟩, ⟨(-881094949520843 : ℚ) / 1152921504606846976, (-876718752955309 : ℚ) / 1152921504606846976⟩, ⟨(-698886799887481 : ℚ) / 1152921504606846976, (-669304601116503 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg7Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
