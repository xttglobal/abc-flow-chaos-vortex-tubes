/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState118
import ABCFlow.N0ReturnData.Q2TangentState117
import ABCFlow.N0ReturnTrace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(35252399106967 : ℚ) / 288230376151711744, (42209938872039 : ℚ) / 288230376151711744⟩, ⟨(-57279286281281 : ℚ) / 1152921504606846976, (-16207717913599 : ℚ) / 1152921504606846976⟩, ⟨(-72350867207217 : ℚ) / 288230376151711744, (-275428945016641 : ℚ) / 1152921504606846976⟩], ![⟨(321441042031301 : ℚ) / 576460752303423488, (96079330780255 : ℚ) / 144115188075855872⟩, ⟨(-126642163774247 : ℚ) / 1152921504606846976, (26541884158333 : ℚ) / 576460752303423488⟩, ⟨(-1178354614461245 : ℚ) / 1152921504606846976, (-1089224934822423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.N0ReturnTrace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
