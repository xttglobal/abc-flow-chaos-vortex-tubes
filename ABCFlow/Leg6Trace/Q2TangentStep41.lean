/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState42
import ABCFlow.Leg6Data.Q2TangentState41
import ABCFlow.Leg6Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(3688461045725 : ℚ) / 288230376151711744, (15504450729387 : ℚ) / 1152921504606846976⟩, ⟨(-6164038281693 : ℚ) / 288230376151711744, (-11745117745267 : ℚ) / 576460752303423488⟩, ⟨(1254445338219 : ℚ) / 288230376151711744, (7036718817707 : ℚ) / 1152921504606846976⟩], ![⟨(146523083651737 : ℚ) / 1152921504606846976, (41785331059519 : ℚ) / 288230376151711744⟩, ⟨(234097439622135 : ℚ) / 1152921504606846976, (304673686517855 : ℚ) / 1152921504606846976⟩, ⟨(153870863196781 : ℚ) / 288230376151711744, (666420088289227 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg6Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
