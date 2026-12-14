/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState21
import ABCFlow.Leg4Data.Q2TangentState20
import ABCFlow.Leg4Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1019731154429 : ℚ) / 576460752303423488, (72309336269 : ℚ) / 36028797018963968⟩, ⟨(-142333781789 : ℚ) / 576460752303423488, (-269226382701 : ℚ) / 1152921504606846976⟩, ⟨(1081637279815 : ℚ) / 576460752303423488, (2375693640139 : ℚ) / 1152921504606846976⟩], ![⟨(-4702568383771 : ℚ) / 72057594037927936, (-63789562672719 : ℚ) / 1152921504606846976⟩, ⟨(-541121421924431 : ℚ) / 1152921504606846976, (-256682264831275 : ℚ) / 576460752303423488⟩, ⟨(-254133790915147 : ℚ) / 576460752303423488, (-120262138513511 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg4Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
