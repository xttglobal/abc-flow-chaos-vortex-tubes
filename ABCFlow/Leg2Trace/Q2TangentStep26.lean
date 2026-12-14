/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState27
import ABCFlow.Leg2Data.Q2TangentState26
import ABCFlow.Leg2Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4944270711785 : ℚ) / 1152921504606846976, (1406071880503 : ℚ) / 288230376151711744⟩, ⟨(-1152608165477 : ℚ) / 1152921504606846976, (-885453509011 : ℚ) / 1152921504606846976⟩, ⟨(2206876496657 : ℚ) / 576460752303423488, (4882532114371 : ℚ) / 1152921504606846976⟩], ![⟨(-19317911299715 : ℚ) / 1152921504606846976, (-11442695187495 : ℚ) / 1152921504606846976⟩, ⟨(-173230675147911 : ℚ) / 288230376151711744, (-668849730342539 : ℚ) / 1152921504606846976⟩, ⟨(-643996786381205 : ℚ) / 1152921504606846976, (-311414281373829 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg2Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
