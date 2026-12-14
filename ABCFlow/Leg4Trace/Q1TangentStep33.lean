/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState34
import ABCFlow.Leg4Data.Q1TangentState33
import ABCFlow.Leg4Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11084511326273 : ℚ) / 1152921504606846976, (12777678615615 : ℚ) / 1152921504606846976⟩, ⟨(-2632799096527 : ℚ) / 576460752303423488, (-4246165969755 : ℚ) / 1152921504606846976⟩, ⟨(8249659639971 : ℚ) / 1152921504606846976, (9323517692091 : ℚ) / 1152921504606846976⟩], ![⟨(30233271214651 : ℚ) / 1152921504606846976, (10200295098217 : ℚ) / 288230376151711744⟩, ⟨(-781901801770283 : ℚ) / 1152921504606846976, (-773254990167299 : ℚ) / 1152921504606846976⟩, ⟨(-697510077091433 : ℚ) / 1152921504606846976, (-691965682324213 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg4Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
