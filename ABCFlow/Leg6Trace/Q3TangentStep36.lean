/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState37
import ABCFlow.Leg6Data.Q3TangentState36
import ABCFlow.Leg6Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(7568274352411 : ℚ) / 576460752303423488, (2015157674775 : ℚ) / 144115188075855872⟩, ⟨(-16545722721411 : ℚ) / 576460752303423488, (-1921761435325 : ℚ) / 72057594037927936⟩, ⟨(-3450714842619 : ℚ) / 576460752303423488, (-3998649412461 : ℚ) / 1152921504606846976⟩], ![⟨(-14693419144449 : ℚ) / 1152921504606846976, (16800843381409 : ℚ) / 576460752303423488⟩, ⟨(625447650273767 : ℚ) / 1152921504606846976, (729039722123245 : ℚ) / 1152921504606846976⟩, ⟨(911100554369313 : ℚ) / 1152921504606846976, (31243892239025 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg6Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
