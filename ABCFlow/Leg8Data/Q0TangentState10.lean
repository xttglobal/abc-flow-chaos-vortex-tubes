/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-134259 : ℚ) / 1152921504606846976, (134259 : ℚ) / 1152921504606846976⟩, ⟨(-114737 : ℚ) / 1152921504606846976, (7171 : ℚ) / 72057594037927936⟩, ⟨(-10701 : ℚ) / 144115188075855872, (10701 : ℚ) / 144115188075855872⟩], ![⟨(-29447037 : ℚ) / 1152921504606846976, (14723519 : ℚ) / 576460752303423488⟩, ⟨(-3159189 : ℚ) / 144115188075855872, (3159189 : ℚ) / 144115188075855872⟩, ⟨(-1181827 : ℚ) / 72057594037927936, (18909235 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state10, box10⟩

end ABCFlow.Leg8Tangent.Q0
