/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState15
import ABCFlow.Leg3Data.Q3TangentState14
import ABCFlow.Leg3Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(869740766499 : ℚ) / 1152921504606846976, (1055132296817 : ℚ) / 1152921504606846976⟩, ⟨(-336584988349 : ℚ) / 576460752303423488, (-275644062635 : ℚ) / 576460752303423488⟩, ⟨(176737785707 : ℚ) / 144115188075855872, (1512561992877 : ℚ) / 1152921504606846976⟩], ![⟨(-83035756973467 : ℚ) / 576460752303423488, (-144468139897091 : ℚ) / 1152921504606846976⟩, ⟨(-47187036040387 : ℚ) / 144115188075855872, (-350854171245481 : ℚ) / 1152921504606846976⟩, ⟨(-85925510153763 : ℚ) / 288230376151711744, (-157894005384463 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg3Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
