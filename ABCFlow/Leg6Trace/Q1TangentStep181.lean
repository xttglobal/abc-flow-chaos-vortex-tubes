/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState182
import ABCFlow.Leg6Data.Q1TangentState181
import ABCFlow.Leg6Trace.Q1Step181

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step181 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step181
  inputBox := box181
  outputBox := box182
  tubeBox := ![![⟨(-374240026272873 : ℚ) / 1152921504606846976, (-300914017437259 : ℚ) / 1152921504606846976⟩, ⟨(-63798072488491 : ℚ) / 576460752303423488, (-22971261312139 : ℚ) / 576460752303423488⟩, ⟨(111149383320699 : ℚ) / 288230376151711744, (254257110628097 : ℚ) / 576460752303423488⟩], ![⟨(496968329418767 : ℚ) / 576460752303423488, (158290400193841 : ℚ) / 144115188075855872⟩, ⟨(254901050620045 : ℚ) / 1152921504606846976, (540027399471513 : ℚ) / 1152921504606846976⟩, ⟨(-1539000461641923 : ℚ) / 1152921504606846976, (-315593470016335 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step181_accepted : step181.check = true := by
  apply step181.check_of_parts ABCFlow.Leg6Trace.Q1.step181_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
