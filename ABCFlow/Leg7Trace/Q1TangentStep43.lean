/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState44
import ABCFlow.Leg7Data.Q1TangentState43
import ABCFlow.Leg7Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(7198765610609 : ℚ) / 144115188075855872, (67289035537869 : ℚ) / 1152921504606846976⟩, ⟨(-42354720242093 : ℚ) / 1152921504606846976, (-17557598038443 : ℚ) / 576460752303423488⟩, ⟨(39110745077711 : ℚ) / 1152921504606846976, (11473006621951 : ℚ) / 288230376151711744⟩], ![⟨(278959390094431 : ℚ) / 1152921504606846976, (331354204114323 : ℚ) / 1152921504606846976⟩, ⟨(-460351867190941 : ℚ) / 576460752303423488, (-903864852889185 : ℚ) / 1152921504606846976⟩, ⟨(-486983845756713 : ℚ) / 1152921504606846976, (-421538127549249 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg7Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
