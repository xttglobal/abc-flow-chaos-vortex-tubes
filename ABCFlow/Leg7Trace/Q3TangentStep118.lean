/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState119
import ABCFlow.Leg7Data.Q3TangentState118
import ABCFlow.Leg7Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(155210712908219 : ℚ) / 1152921504606846976, (93573397541591 : ℚ) / 576460752303423488⟩, ⟨(-18214682281535 : ℚ) / 288230376151711744, (-25664222061447 : ℚ) / 1152921504606846976⟩, ⟨(-162456574286453 : ℚ) / 576460752303423488, (-38653679402415 : ℚ) / 144115188075855872⟩], ![⟨(698658669851519 : ℚ) / 1152921504606846976, (842813472178377 : ℚ) / 1152921504606846976⟩, ⟨(-183545023409333 : ℚ) / 1152921504606846976, (21624946126509 : ℚ) / 1152921504606846976⟩, ⟨(-324396787595851 : ℚ) / 288230376151711744, (-1196765341131311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg7Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
