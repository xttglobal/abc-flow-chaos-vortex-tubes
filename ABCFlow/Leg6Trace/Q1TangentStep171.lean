/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState172
import ABCFlow.Leg6Data.Q1TangentState171
import ABCFlow.Leg6Trace.Q1Step171

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step171 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step171
  inputBox := box171
  outputBox := box172
  tubeBox := ![![⟨(-51021505016093 : ℚ) / 1152921504606846976, (-19572019931547 : ℚ) / 1152921504606846976⟩, ⟨(216522046711009 : ℚ) / 576460752303423488, (515092298442655 : ℚ) / 1152921504606846976⟩, ⟨(521659028382927 : ℚ) / 1152921504606846976, (299070339538903 : ℚ) / 576460752303423488⟩], ![⟨(264588572855415 : ℚ) / 1152921504606846976, (87684557479739 : ℚ) / 288230376151711744⟩, ⟨(-1344832632606799 : ℚ) / 1152921504606846976, (-1106420435305039 : ℚ) / 1152921504606846976⟩, ⟨(-359971128372853 : ℚ) / 288230376151711744, (-1236763765127149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step171_accepted : step171.check = true := by
  apply step171.check_of_parts ABCFlow.Leg6Trace.Q1.step171_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
