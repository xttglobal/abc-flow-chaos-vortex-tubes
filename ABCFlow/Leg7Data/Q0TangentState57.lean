/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2708478913 : ℚ) / 1152921504606846976, (2708476939 : ℚ) / 1152921504606846976⟩, ⟨(-538441505 : ℚ) / 576460752303423488, (538441495 : ℚ) / 576460752303423488⟩, ⟨(-437473453 : ℚ) / 576460752303423488, (437473453 : ℚ) / 576460752303423488⟩], ![⟨(-61660254179 : ℚ) / 576460752303423488, (123320508439 : ℚ) / 1152921504606846976⟩, ⟨(-5912672355 : ℚ) / 576460752303423488, (11825344713 : ℚ) / 1152921504606846976⟩, ⟨(-4507900647 : ℚ) / 576460752303423488, (563487581 : ℚ) / 72057594037927936⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state57, box57⟩

end ABCFlow.Leg7Tangent.Q0
