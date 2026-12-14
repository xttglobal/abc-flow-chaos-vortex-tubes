/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState77
import ABCFlow.Leg3Data.Q3TangentState76
import ABCFlow.Leg3Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(76461701285143 : ℚ) / 576460752303423488, (84845454348171 : ℚ) / 576460752303423488⟩, ⟨(-191440821603463 : ℚ) / 1152921504606846976, (-5722941587197 : ℚ) / 36028797018963968⟩, ⟨(-113552449427331 : ℚ) / 1152921504606846976, (-82142030364915 : ℚ) / 1152921504606846976⟩], ![⟨(677061145533365 : ℚ) / 1152921504606846976, (794095024536857 : ℚ) / 1152921504606846976⟩, ⟨(-1120243409502685 : ℚ) / 1152921504606846976, (-1029125377475075 : ℚ) / 1152921504606846976⟩, ⟨(-175078026256783 : ℚ) / 1152921504606846976, (-412408878423 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg3Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
