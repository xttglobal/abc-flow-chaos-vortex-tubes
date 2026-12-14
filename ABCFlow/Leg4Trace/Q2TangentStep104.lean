/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState105
import ABCFlow.Leg4Data.Q2TangentState104
import ABCFlow.Leg4Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-168878196606389 : ℚ) / 1152921504606846976, (-34659314577607 : ℚ) / 288230376151711744⟩, ⟨(-446754806933301 : ℚ) / 576460752303423488, (-790147810466783 : ℚ) / 1152921504606846976⟩, ⟨(-239495419370789 : ℚ) / 288230376151711744, (-853408951544763 : ℚ) / 1152921504606846976⟩], ![⟨(-248263974666071 : ℚ) / 576460752303423488, (-95422560893251 : ℚ) / 288230376151711744⟩, ⟨(-1557290327426451 : ℚ) / 576460752303423488, (-2737115054779175 : ℚ) / 1152921504606846976⟩, ⟨(-3249287104511633 : ℚ) / 1152921504606846976, (-2872382370083437 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg4Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
