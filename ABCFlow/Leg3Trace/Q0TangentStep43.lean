/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState44
import ABCFlow.Leg3Data.Q0TangentState43
import ABCFlow.Leg3Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(52229301791169 : ℚ) / 1152921504606846976, (30546835488575 : ℚ) / 576460752303423488⟩, ⟨(-19768709456551 : ℚ) / 576460752303423488, (-16388844001255 : ℚ) / 576460752303423488⟩, ⟨(35883929276029 : ℚ) / 1152921504606846976, (42195175878259 : ℚ) / 1152921504606846976⟩], ![⟨(9218697693735 : ℚ) / 36028797018963968, (87607203974767 : ℚ) / 288230376151711744⟩, ⟨(-26634451142955 : ℚ) / 36028797018963968, (-831434407903547 : ℚ) / 1152921504606846976⟩, ⟨(-190688828389613 : ℚ) / 576460752303423488, (-156839259662895 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg3Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
