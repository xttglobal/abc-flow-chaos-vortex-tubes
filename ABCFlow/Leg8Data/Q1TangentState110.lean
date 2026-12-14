/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-48474238929 : ℚ) / 144115188075855872, (387793911543 : ℚ) / 1152921504606846976⟩, ⟨(-394328242649 : ℚ) / 1152921504606846976, (394328242645 : ℚ) / 1152921504606846976⟩, ⟨(-356939235787 : ℚ) / 1152921504606846976, (356939235795 : ℚ) / 1152921504606846976⟩], ![⟨(-2682762228753 : ℚ) / 1152921504606846976, (2682762229481 : ℚ) / 1152921504606846976⟩, ⟨(-2419455304373 : ℚ) / 1152921504606846976, (604863826087 : ℚ) / 288230376151711744⟩, ⟨(-2093075015137 : ℚ) / 1152921504606846976, (1046537507577 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state110, box110⟩

end ABCFlow.Leg8Tangent.Q1
