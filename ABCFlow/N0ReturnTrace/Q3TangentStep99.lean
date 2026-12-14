/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState100
import ABCFlow.N0ReturnData.Q3TangentState99
import ABCFlow.N0ReturnTrace.Q3Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-121979757424777 : ℚ) / 576460752303423488, (-56243523076651 : ℚ) / 288230376151711744⟩, ⟨(-1139173905890129 : ℚ) / 1152921504606846976, (-1057010548670747 : ℚ) / 1152921504606846976⟩, ⟨(-600265108702287 : ℚ) / 576460752303423488, (-280586406712013 : ℚ) / 288230376151711744⟩], ![⟨(-809161022903199 : ℚ) / 1152921504606846976, (-722568736300349 : ℚ) / 1152921504606846976⟩, ⟨(-2069269793782887 : ℚ) / 576460752303423488, (-955352993947757 : ℚ) / 288230376151711744⟩, ⟨(-4238305734577287 : ℚ) / 1152921504606846976, (-1969883838134591 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.N0ReturnTrace.Q3.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
