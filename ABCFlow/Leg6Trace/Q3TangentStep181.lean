/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState182
import ABCFlow.Leg6Data.Q3TangentState181
import ABCFlow.Leg6Trace.Q3Step181

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step181 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step181
  inputBox := box181
  outputBox := box182
  tubeBox := ![![⟨(-11671047307391 : ℚ) / 36028797018963968, (-75041738275329 : ℚ) / 288230376151711744⟩, ⟨(-31583038694631 : ℚ) / 288230376151711744, (-44688144177373 : ℚ) / 1152921504606846976⟩, ⟨(444253714528087 : ℚ) / 1152921504606846976, (508085353856021 : ℚ) / 1152921504606846976⟩], ![⟨(498112001912139 : ℚ) / 576460752303423488, (634893183774401 : ℚ) / 576460752303423488⟩, ⟨(252120736102233 : ℚ) / 1152921504606846976, (134617012983279 : ℚ) / 288230376151711744⟩, ⟨(-1544619035826739 : ℚ) / 1152921504606846976, (-633504977552815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step181_accepted : step181.check = true := by
  apply step181.check_of_parts ABCFlow.Leg6Trace.Q3.step181_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
