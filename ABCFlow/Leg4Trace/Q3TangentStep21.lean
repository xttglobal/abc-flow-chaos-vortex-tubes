/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState22
import ABCFlow.Leg4Data.Q3TangentState21
import ABCFlow.Leg4Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1156569850909 : ℚ) / 576460752303423488, (2621133430843 : ℚ) / 1152921504606846976⟩, ⟨(-313663978543 : ℚ) / 1152921504606846976, (-280816591217 : ℚ) / 1152921504606846976⟩, ⟨(296851695823 : ℚ) / 144115188075855872, (2611659309937 : ℚ) / 1152921504606846976⟩], ![⟨(-32407174252613 : ℚ) / 576460752303423488, (-13615127207085 : ℚ) / 288230376151711744⟩, ⟨(-568536757916961 : ℚ) / 1152921504606846976, (-270416258213063 : ℚ) / 576460752303423488⟩, ⟨(-66833279898867 : ℚ) / 144115188075855872, (-126936927520733 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg4Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
