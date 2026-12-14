/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-24781 : ℚ) / 576460752303423488, (24781 : ℚ) / 576460752303423488⟩, ⟨(-48001 : ℚ) / 1152921504606846976, (47999 : ℚ) / 1152921504606846976⟩, ⟨(-7549 : ℚ) / 288230376151711744, (7549 : ℚ) / 288230376151711744⟩], ![⟨(-115091 : ℚ) / 288230376151711744, (57545 : ℚ) / 144115188075855872⟩, ⟨(-446567 : ℚ) / 1152921504606846976, (223285 : ℚ) / 576460752303423488⟩, ⟨(-285597 : ℚ) / 1152921504606846976, (285599 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state6, box6⟩

end ABCFlow.Leg6Tangent.Q1
