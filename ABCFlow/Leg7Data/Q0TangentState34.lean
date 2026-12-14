/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12229687 : ℚ) / 1152921504606846976, (12229639 : ℚ) / 1152921504606846976⟩, ⟨(-815329 : ℚ) / 144115188075855872, (3261295 : ℚ) / 576460752303423488⟩, ⟨(-526661 : ℚ) / 288230376151711744, (526661 : ℚ) / 288230376151711744⟩], ![⟨(-1060662759 : ℚ) / 576460752303423488, (1060662759 : ℚ) / 576460752303423488⟩, ⟨(-1002069233 : ℚ) / 1152921504606846976, (1002069241 : ℚ) / 1152921504606846976⟩, ⟨(-112850345 : ℚ) / 576460752303423488, (225700691 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state34, box34⟩

end ABCFlow.Leg7Tangent.Q0
