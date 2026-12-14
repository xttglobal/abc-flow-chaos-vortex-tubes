/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState105
import ABCFlow.Leg2Data.Q2TangentState104
import ABCFlow.Leg2Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-113063961364797 : ℚ) / 1152921504606846976, (-84820776118953 : ℚ) / 1152921504606846976⟩, ⟨(-655108885479367 : ℚ) / 1152921504606846976, (-4434375029163 : ℚ) / 9007199254740992⟩, ⟨(-356165445859701 : ℚ) / 576460752303423488, (-621561895445375 : ℚ) / 1152921504606846976⟩], ![⟨(-326786523920733 : ℚ) / 1152921504606846976, (-210318365582779 : ℚ) / 1152921504606846976⟩, ⟨(-639125703334817 : ℚ) / 288230376151711744, (-551381447258451 : ℚ) / 288230376151711744⟩, ⟨(-2688413085506051 : ℚ) / 1152921504606846976, (-1166067310911913 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg2Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
