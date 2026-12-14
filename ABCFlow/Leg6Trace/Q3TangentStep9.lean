/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState10
import ABCFlow.Leg6Data.Q3TangentState9
import ABCFlow.Leg6Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15150344828345 : ℚ) / 1152921504606846976, (-7311386157373 : ℚ) / 576460752303423488⟩, ⟨(-3100061391515 : ℚ) / 288230376151711744, (-11277583973935 : ℚ) / 1152921504606846976⟩, ⟨(361173892367 : ℚ) / 288230376151711744, (1489782940597 : ℚ) / 1152921504606846976⟩], ![⟨(-44589975924223 : ℚ) / 1152921504606846976, (-9138947229421 : ℚ) / 288230376151711744⟩, ⟨(16263169854915 : ℚ) / 144115188075855872, (139259370636387 : ℚ) / 1152921504606846976⟩, ⟨(131733576891165 : ℚ) / 1152921504606846976, (151715807544223 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg6Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
