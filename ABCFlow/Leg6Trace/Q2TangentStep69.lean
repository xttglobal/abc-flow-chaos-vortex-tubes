/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState70
import ABCFlow.Leg6Data.Q2TangentState69
import ABCFlow.Leg6Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(-55407880153427 : ℚ) / 576460752303423488, (-99892260005789 : ℚ) / 1152921504606846976⟩, ⟨(-136850376370729 : ℚ) / 1152921504606846976, (-31379697438249 : ℚ) / 288230376151711744⟩, ⟨(37198196909373 : ℚ) / 576460752303423488, (88040603593429 : ℚ) / 1152921504606846976⟩], ![⟨(-974014490861891 : ℚ) / 1152921504606846976, (-871610301603375 : ℚ) / 1152921504606846976⟩, ⟨(-712028813382253 : ℚ) / 576460752303423488, (-165427809919219 : ℚ) / 144115188075855872⟩, ⟨(83637986996723 : ℚ) / 144115188075855872, (409271633827275 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg6Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
