/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState138
import ABCFlow.Leg6Data.Q2TangentState137
import ABCFlow.Leg6Trace.Q2Step137

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step137 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step137
  inputBox := box137
  outputBox := box138
  tubeBox := ![![⟨(-37257212003673 : ℚ) / 144115188075855872, (-134803699730043 : ℚ) / 576460752303423488⟩, ⟨(324323917048373 : ℚ) / 1152921504606846976, (334374405403417 : ℚ) / 1152921504606846976⟩, ⟨(95432111416387 : ℚ) / 576460752303423488, (246940049976489 : ℚ) / 1152921504606846976⟩], ![⟨(688987810239227 : ℚ) / 1152921504606846976, (209755544648505 : ℚ) / 288230376151711744⟩, ⟨(-339299609675813 : ℚ) / 288230376151711744, (-310406708944885 : ℚ) / 288230376151711744⟩, ⟨(-150315448303901 : ℚ) / 1152921504606846976, (27381426442867 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step137_accepted : step137.check = true := by
  apply step137.check_of_parts ABCFlow.Leg6Trace.Q2.step137_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
