/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState66
import ABCFlow.Leg3Data.Q2TangentState65
import ABCFlow.Leg3Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(498320533489061 : ℚ) / 1152921504606846976, (273026253496141 : ℚ) / 576460752303423488⟩, ⟨(-521370966980767 : ℚ) / 1152921504606846976, (-119567723429179 : ℚ) / 288230376151711744⟩, ⟨(343795700969717 : ℚ) / 1152921504606846976, (196977586819691 : ℚ) / 576460752303423488⟩], ![⟨(3006903738410691 : ℚ) / 1152921504606846976, (1668254598539213 : ℚ) / 576460752303423488⟩, ⟨(-1786737382246469 : ℚ) / 576460752303423488, (-3259798812975183 : ℚ) / 1152921504606846976⟩, ⟨(2454020291512539 : ℚ) / 1152921504606846976, (1375740067731373 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg3Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
