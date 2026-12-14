/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-24628043 : ℚ) / 288230376151711744, (98511947 : ℚ) / 1152921504606846976⟩, ⟨(-12054437 : ℚ) / 576460752303423488, (3013605 : ℚ) / 144115188075855872⟩, ⟨(-7661689 : ℚ) / 576460752303423488, (7661689 : ℚ) / 576460752303423488⟩], ![⟨(-5754614319 : ℚ) / 576460752303423488, (1438653581 : ℚ) / 144115188075855872⟩, ⟨(-1602786191 : ℚ) / 1152921504606846976, (1602786195 : ℚ) / 1152921504606846976⟩, ⟨(-612351995 : ℚ) / 1152921504606846976, (612351995 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state43, box43⟩

end ABCFlow.Leg7Tangent.Q0
