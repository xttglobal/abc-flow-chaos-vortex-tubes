/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState190
import ABCFlow.Leg6Data.Q0TangentState189
import ABCFlow.Leg6Trace.Q0Step189

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step189 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step189
  inputBox := box189
  outputBox := box190
  tubeBox := ![![⟨(-916689190312143 : ℚ) / 1152921504606846976, (-431606540891255 : ℚ) / 576460752303423488⟩, ⟨(-706654809598123 : ℚ) / 1152921504606846976, (-661568721472239 : ℚ) / 1152921504606846976⟩, ⟨(475524281619833 : ℚ) / 576460752303423488, (1009693325456369 : ℚ) / 1152921504606846976⟩], ![⟨(2714480273917721 : ℚ) / 1152921504606846976, (1492908449915841 : ℚ) / 576460752303423488⟩, ⟨(2184878131896723 : ℚ) / 1152921504606846976, (602873333769681 : ℚ) / 288230376151711744⟩, ⟨(-815158838764755 : ℚ) / 288230376151711744, (-1480674590633839 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step189_accepted : step189.check = true := by
  apply step189.check_of_parts ABCFlow.Leg6Trace.Q0.step189_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
