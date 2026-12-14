/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState126
import ABCFlow.Leg2Data.Q3TangentState125
import ABCFlow.Leg2Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(13950376826599 : ℚ) / 36028797018963968, (131053052759611 : ℚ) / 288230376151711744⟩, ⟨(80557589338831 : ℚ) / 288230376151711744, (398251429668177 : ℚ) / 1152921504606846976⟩, ⟨(-596342382801121 : ℚ) / 1152921504606846976, (-519593224155765 : ℚ) / 1152921504606846976⟩], ![⟨(1050335191824747 : ℚ) / 576460752303423488, (1248092352306811 : ℚ) / 576460752303423488⟩, ⟨(1616216523684969 : ℚ) / 1152921504606846976, (499447634410189 : ℚ) / 288230376151711744⟩, ⟨(-355853778214895 : ℚ) / 144115188075855872, (-2440209646269497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg2Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
