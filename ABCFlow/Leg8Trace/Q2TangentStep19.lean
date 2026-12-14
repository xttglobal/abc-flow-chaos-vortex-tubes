/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState20
import ABCFlow.Leg8Data.Q2TangentState19
import ABCFlow.Leg8Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2337294442993 : ℚ) / 1152921504606846976, (664472657869 : ℚ) / 288230376151711744⟩, ⟨(-384771352731 : ℚ) / 1152921504606846976, (-169052125327 : ℚ) / 576460752303423488⟩, ⟨(161044589363 : ℚ) / 72057594037927936, (705971624927 : ℚ) / 288230376151711744⟩], ![⟨(-84939439965993 : ℚ) / 1152921504606846976, (-35995036383569 : ℚ) / 576460752303423488⟩, ⟨(-514992249600887 : ℚ) / 1152921504606846976, (-487006199082065 : ℚ) / 1152921504606846976⟩, ⟨(-481161994719113 : ℚ) / 1152921504606846976, (-226886772111325 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg8Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
