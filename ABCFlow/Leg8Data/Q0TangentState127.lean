/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-3297171188453 : ℚ) / 576460752303423488, (6594342376281 : ℚ) / 1152921504606846976⟩, ⟨(-856539506241 : ℚ) / 1152921504606846976, (856539506227 : ℚ) / 1152921504606846976⟩, ⟨(-236012114341 : ℚ) / 1152921504606846976, (236012114335 : ℚ) / 1152921504606846976⟩], ![⟨(-39815795282555 : ℚ) / 1152921504606846976, (39815795286341 : ℚ) / 1152921504606846976⟩, ⟨(-5071135277593 : ℚ) / 1152921504606846976, (2535567638803 : ℚ) / 576460752303423488⟩, ⟨(-85936110005 : ℚ) / 72057594037927936, (343744440021 : ℚ) / 288230376151711744⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state127, box127⟩

end ABCFlow.Leg8Tangent.Q0
