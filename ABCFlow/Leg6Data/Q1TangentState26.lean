/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-15140625 : ℚ) / 1152921504606846976, (15140607 : ℚ) / 1152921504606846976⟩, ⟨(-8987733 : ℚ) / 1152921504606846976, (2246931 : ℚ) / 288230376151711744⟩, ⟨(-2748323 : ℚ) / 576460752303423488, (5496647 : ℚ) / 1152921504606846976⟩], ![⟨(-60416387 : ℚ) / 288230376151711744, (241665573 : ℚ) / 1152921504606846976⟩, ⟨(-151699735 : ℚ) / 1152921504606846976, (151699767 : ℚ) / 1152921504606846976⟩, ⟨(-53518353 : ℚ) / 576460752303423488, (26759177 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state26, box26⟩

end ABCFlow.Leg6Tangent.Q1
