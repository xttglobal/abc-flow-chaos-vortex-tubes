/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState28
import ABCFlow.Leg6Data.Q3TangentState27
import ABCFlow.Leg6Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(-632443015449 : ℚ) / 144115188075855872, (-2092865508383 : ℚ) / 1152921504606846976⟩, ⟨(-41039327957817 : ℚ) / 1152921504606846976, (-9732597484335 : ℚ) / 288230376151711744⟩, ⟨(-18721012305099 : ℚ) / 1152921504606846976, (-16676176837815 : ℚ) / 1152921504606846976⟩], ![⟨(-4860791592147 : ℚ) / 18014398509481984, (-303037977534129 : ℚ) / 1152921504606846976⟩, ⟨(487601986809077 : ℚ) / 576460752303423488, (1067076985532407 : ℚ) / 1152921504606846976⟩, ⟨(596852465917061 : ℚ) / 576460752303423488, (1290776362825287 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg6Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
