/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState30
import ABCFlow.Leg3Data.Q1TangentState29
import ABCFlow.Leg3Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(6807344221393 : ℚ) / 1152921504606846976, (7786323802085 : ℚ) / 1152921504606846976⟩, ⟨(-1138304068559 : ℚ) / 576460752303423488, (-1784859403743 : ℚ) / 1152921504606846976⟩, ⟨(5591847022867 : ℚ) / 1152921504606846976, (6227499770887 : ℚ) / 1152921504606846976⟩], ![⟨(439356727571 : ℚ) / 144115188075855872, (12020846217921 : ℚ) / 1152921504606846976⟩, ⟨(-46714325906001 : ℚ) / 72057594037927936, (-182174445727103 : ℚ) / 288230376151711744⟩, ⟨(-171030171661209 : ℚ) / 288230376151711744, (-83803104620471 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg3Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
