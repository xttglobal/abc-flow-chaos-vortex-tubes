/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState30
import ABCFlow.M0QuadraticData.TangentState29
import ABCFlow.M0QuadraticTrace.Step29

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step29 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(-3860811279667 : ℚ) / 576460752303423488, (-6738776286023 : ℚ) / 1152921504606846976⟩, ⟨(230820334777 : ℚ) / 144115188075855872, (2338300120155 : ℚ) / 1152921504606846976⟩, ⟨(-765475445359 : ℚ) / 144115188075855872, (-2738065966945 : ℚ) / 576460752303423488⟩], ![⟨(15172292226137 : ℚ) / 288230376151711744, (15817332335159 : ℚ) / 288230376151711744⟩, ⟨(175837122071097 : ℚ) / 288230376151711744, (89775060726769 : ℚ) / 144115188075855872⟩, ⟨(360361063875401 : ℚ) / 576460752303423488, (740894950298543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts M0QuadraticTrace.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
