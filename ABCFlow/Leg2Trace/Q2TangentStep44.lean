/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState45
import ABCFlow.Leg2Data.Q2TangentState44
import ABCFlow.Leg2Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(65511167843205 : ℚ) / 1152921504606846976, (76694658546727 : ℚ) / 1152921504606846976⟩, ⟨(-51070136045555 : ℚ) / 1152921504606846976, (-21189639881945 : ℚ) / 576460752303423488⟩, ⟨(45215442324593 : ℚ) / 1152921504606846976, (53289373056051 : ℚ) / 1152921504606846976⟩], ![⟨(178888398865621 : ℚ) / 576460752303423488, (212235119630297 : ℚ) / 576460752303423488⟩, ⟨(-888442568918911 : ℚ) / 1152921504606846976, (-214555530862887 : ℚ) / 288230376151711744⟩, ⟨(-309350556417739 : ℚ) / 1152921504606846976, (-7227269411331 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg2Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
