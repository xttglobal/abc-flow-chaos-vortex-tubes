/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-89240590693 : ℚ) / 288230376151711744, (178481181713 : ℚ) / 576460752303423488⟩, ⟨(-13960998797 : ℚ) / 36028797018963968, (446751961519 : ℚ) / 1152921504606846976⟩, ⟨(-164404329605 : ℚ) / 576460752303423488, (328808659227 : ℚ) / 1152921504606846976⟩], ![⟨(-1449762383797 : ℚ) / 576460752303423488, (2899524768275 : ℚ) / 1152921504606846976⟩, ⟨(-832668347619 : ℚ) / 288230376151711744, (1665336695237 : ℚ) / 576460752303423488⟩, ⟨(-2385476229975 : ℚ) / 1152921504606846976, (2385476229981 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state113, box113⟩

end ABCFlow.Leg3Tangent.Q1
