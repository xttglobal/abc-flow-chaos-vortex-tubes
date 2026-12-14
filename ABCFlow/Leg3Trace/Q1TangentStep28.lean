/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState29
import ABCFlow.Leg3Data.Q1TangentState28
import ABCFlow.Leg3Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(5964737702781 : ℚ) / 1152921504606846976, (6809518440689 : ℚ) / 1152921504606846976⟩, ⟨(-1786329540543 : ℚ) / 1152921504606846976, (-694711557675 : ℚ) / 576460752303423488⟩, ⟨(1258905041567 : ℚ) / 288230376151711744, (5593359314553 : ℚ) / 1152921504606846976⟩], ![⟨(-554520380001 : ℚ) / 144115188075855872, (3633171634659 : ℚ) / 1152921504606846976⟩, ⟨(-365632273505923 : ℚ) / 576460752303423488, (-88818121825389 : ℚ) / 144115188075855872⟩, ⟨(-673948022985759 : ℚ) / 1152921504606846976, (-657377672241249 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg3Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
