/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState125
import ABCFlow.Leg2Data.Q3TangentState124
import ABCFlow.Leg2Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(385609070568693 : ℚ) / 1152921504606846976, (227771837418457 : ℚ) / 576460752303423488⟩, ⟨(259516843236807 : ℚ) / 1152921504606846976, (330359251970569 : ℚ) / 1152921504606846976⟩, ⟨(-530238561421443 : ℚ) / 1152921504606846976, (-461073174277703 : ℚ) / 1152921504606846976⟩], ![⟨(1815314558050999 : ℚ) / 1152921504606846976, (1084632516421005 : ℚ) / 576460752303423488⟩, ⟨(1321408035216783 : ℚ) / 1152921504606846976, (1674400300680831 : ℚ) / 1152921504606846976⟩, ⟨(-1259756564157245 : ℚ) / 576460752303423488, (-538018567926099 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg2Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
