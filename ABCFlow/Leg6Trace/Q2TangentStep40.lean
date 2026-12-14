/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState41
import ABCFlow.Leg6Data.Q2TangentState40
import ABCFlow.Leg6Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(15495701079643 : ℚ) / 1152921504606846976, (16012001987931 : ℚ) / 1152921504606846976⟩, ⟨(-12902777907857 : ℚ) / 576460752303423488, (-24334578671739 : ℚ) / 1152921504606846976⟩, ⟨(2987000103187 : ℚ) / 1152921504606846976, (5182172258619 : ℚ) / 1152921504606846976⟩], ![⟨(125910500772869 : ℚ) / 1152921504606846976, (38143389828447 : ℚ) / 288230376151711744⟩, ⟨(148485915896301 : ℚ) / 576460752303423488, (375277128498445 : ℚ) / 1152921504606846976⟩, ⟨(658211167132979 : ℚ) / 1152921504606846976, (358683822826547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg6Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
