/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState59
import ABCFlow.M0QuadraticData.TangentState58
import ABCFlow.M0QuadraticTrace.Step58

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step58 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(-565524155509495 : ℚ) / 1152921504606846976, (-506141229717651 : ℚ) / 1152921504606846976⟩, ⟨(98787743001805 : ℚ) / 288230376151711744, (444064969032243 : ℚ) / 1152921504606846976⟩, ⟨(-507741447710845 : ℚ) / 1152921504606846976, (-448721293332591 : ℚ) / 1152921504606846976⟩], ![⟨(2819404071324269 : ℚ) / 1152921504606846976, (3197144281209211 : ℚ) / 1152921504606846976⟩, ⟨(-2528087404801337 : ℚ) / 1152921504606846976, (-1085307076452267 : ℚ) / 576460752303423488⟩, ⟨(363062988379049 : ℚ) / 144115188075855872, (817949872651931 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts M0QuadraticTrace.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
