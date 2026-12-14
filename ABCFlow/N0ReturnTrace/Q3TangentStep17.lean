/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState18
import ABCFlow.N0ReturnData.Q3TangentState17
import ABCFlow.N0ReturnTrace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1675254581895 : ℚ) / 1152921504606846976, (1927319867781 : ℚ) / 1152921504606846976⟩, ⟨(-232331493407 : ℚ) / 576460752303423488, (-189127154461 : ℚ) / 576460752303423488⟩, ⟨(2040391790649 : ℚ) / 1152921504606846976, (2222772470867 : ℚ) / 1152921504606846976⟩], ![⟨(-112432851579223 : ℚ) / 1152921504606846976, (-1506423278065 : ℚ) / 18014398509481984⟩, ⟨(-229379142237385 : ℚ) / 576460752303423488, (-431343410832587 : ℚ) / 1152921504606846976⟩, ⟨(-212760768227909 : ℚ) / 576460752303423488, (-398115431281707 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.N0ReturnTrace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
