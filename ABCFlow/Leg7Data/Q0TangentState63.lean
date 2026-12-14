/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-11184696919 : ℚ) / 1152921504606846976, (11184693795 : ℚ) / 1152921504606846976⟩, ⟨(-415790819 : ℚ) / 72057594037927936, (6652653091 : ℚ) / 1152921504606846976⟩, ⟨(-1958103919 : ℚ) / 288230376151711744, (7832415675 : ℚ) / 1152921504606846976⟩], ![⟨(-126771350075 : ℚ) / 576460752303423488, (126771350137 : ℚ) / 576460752303423488⟩, ⟨(-14335442725 : ℚ) / 288230376151711744, (7167721363 : ℚ) / 144115188075855872⟩, ⟨(-33302662631 : ℚ) / 576460752303423488, (4162832829 : ℚ) / 72057594037927936⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state63, box63⟩

end ABCFlow.Leg7Tangent.Q0
