/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState78
import ABCFlow.Leg6Data.Q2TangentState77
import ABCFlow.Leg6Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(-18995653503931 : ℚ) / 576460752303423488, (-31850811856047 : ℚ) / 1152921504606846976⟩, ⟨(-69760506786677 : ℚ) / 1152921504606846976, (-32566968036375 : ℚ) / 576460752303423488⟩, ⟨(-13107395386053 : ℚ) / 1152921504606846976, (-4425419232535 : ℚ) / 1152921504606846976⟩], ![⟨(-73766571133355 : ℚ) / 288230376151711744, (-118047645047877 : ℚ) / 576460752303423488⟩, ⟨(-434064149432113 : ℚ) / 576460752303423488, (-835871725455411 : ℚ) / 1152921504606846976⟩, ⟨(-144047784140745 : ℚ) / 576460752303423488, (-190821013312541 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg6Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
