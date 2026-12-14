/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState30
import ABCFlow.Leg6Data.Q0TangentState29
import ABCFlow.Leg6Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(811917710545 : ℚ) / 1152921504606846976, (3861154442839 : ℚ) / 1152921504606846976⟩, ⟨(-5363154867511 : ℚ) / 144115188075855872, (-41652880432857 : ℚ) / 1152921504606846976⟩, ⟨(-9995260841575 : ℚ) / 576460752303423488, (-18985653350583 : ℚ) / 1152921504606846976⟩], ![⟨(-148488798560779 : ℚ) / 576460752303423488, (-68961609673475 : ℚ) / 288230376151711744⟩, ⟨(1096701629196391 : ℚ) / 1152921504606846976, (1152966483766571 : ℚ) / 1152921504606846976⟩, ⟨(1320372091432563 : ℚ) / 1152921504606846976, (1377399793068961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg6Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
