/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState32
import ABCFlow.Leg3Data.Q3TangentState31
import ABCFlow.Leg3Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(8911609443361 : ℚ) / 1152921504606846976, (10232614371933 : ℚ) / 1152921504606846976⟩, ⟨(-3608627793557 : ℚ) / 1152921504606846976, (-718085191719 : ℚ) / 288230376151711744⟩, ⟨(3474244306121 : ℚ) / 576460752303423488, (7788159672185 : ℚ) / 1152921504606846976⟩], ![⟨(21128632838633 : ℚ) / 1152921504606846976, (31148522855131 : ℚ) / 1152921504606846976⟩, ⟨(-773719555374203 : ℚ) / 1152921504606846976, (-759346563860943 : ℚ) / 1152921504606846976⟩, ⟨(-693987047912337 : ℚ) / 1152921504606846976, (-343542680527069 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg3Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
