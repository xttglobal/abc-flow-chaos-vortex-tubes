/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState179
import ABCFlow.Leg6Data.Q3TangentState178
import ABCFlow.Leg6Trace.Q3Step178

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step178 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step178
  inputBox := box178
  outputBox := box179
  tubeBox := ![![⟨(-118503806750923 : ℚ) / 576460752303423488, (-190583039120737 : ℚ) / 1152921504606846976⟩, ⟨(7262727038765 : ℚ) / 144115188075855872, (125030833377191 : ℚ) / 1152921504606846976⟩, ⟨(394477492429909 : ℚ) / 1152921504606846976, (209361781817559 : ℚ) / 576460752303423488⟩], ![⟨(685299015089409 : ℚ) / 1152921504606846976, (851770620140959 : ℚ) / 1152921504606846976⟩, ⟨(-266983375925437 : ℚ) / 1152921504606846976, (-9621818044855 : ℚ) / 288230376151711744⟩, ⟨(-1185747106028887 : ℚ) / 1152921504606846976, (-525021231003527 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step178_accepted : step178.check = true := by
  apply step178.check_of_parts ABCFlow.Leg6Trace.Q3.step178_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
