/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState188
import ABCFlow.Leg6Data.Q0TangentState187
import ABCFlow.Leg6Trace.Q0Step187

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step187 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step187
  inputBox := box187
  outputBox := box188
  tubeBox := ![![⟨(-224515653951411 : ℚ) / 288230376151711744, (-185224527974277 : ℚ) / 288230376151711744⟩, ⟨(-344484750456407 : ℚ) / 576460752303423488, (-270303453512949 : ℚ) / 576460752303423488⟩, ⟨(417510666095709 : ℚ) / 576460752303423488, (496253343120627 : ℚ) / 576460752303423488⟩], ![⟨(2329804059764465 : ℚ) / 1152921504606846976, (2925965987220009 : ℚ) / 1152921504606846976⟩, ⟨(1797885393963361 : ℚ) / 1152921504606846976, (2354445176529351 : ℚ) / 1152921504606846976⟩, ⟨(-3202669996749163 : ℚ) / 1152921504606846976, (-321929434103711 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step187_accepted : step187.check = true := by
  apply step187.check_of_parts ABCFlow.Leg6Trace.Q0.step187_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
