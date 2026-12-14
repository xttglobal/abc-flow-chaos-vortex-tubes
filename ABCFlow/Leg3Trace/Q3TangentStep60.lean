/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState61
import ABCFlow.Leg3Data.Q3TangentState60
import ABCFlow.Leg3Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(283747913951383 : ℚ) / 576460752303423488, (609176824094253 : ℚ) / 1152921504606846976⟩, ⟨(-279568538068561 : ℚ) / 576460752303423488, (-514043920555869 : ℚ) / 1152921504606846976⟩, ⟨(219164817006417 : ℚ) / 576460752303423488, (235440115374321 : ℚ) / 576460752303423488⟩], ![⟨(3535704290836643 : ℚ) / 1152921504606846976, (1902396586617419 : ℚ) / 576460752303423488⟩, ⟨(-3916095352039715 : ℚ) / 1152921504606846976, (-1814610093633845 : ℚ) / 576460752303423488⟩, ⟨(177184745758665 : ℚ) / 72057594037927936, (3097668650385223 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg3Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
