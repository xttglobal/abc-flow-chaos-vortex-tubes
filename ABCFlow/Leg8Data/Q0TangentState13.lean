/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-271501 : ℚ) / 1152921504606846976, (271501 : ℚ) / 1152921504606846976⟩, ⟨(-24111 : ℚ) / 144115188075855872, (192887 : ℚ) / 1152921504606846976⟩, ⟨(-28465 : ℚ) / 288230376151711744, (56929 : ℚ) / 576460752303423488⟩], ![⟨(-7483331 : ℚ) / 144115188075855872, (59866653 : ℚ) / 1152921504606846976⟩, ⟨(-10665673 : ℚ) / 288230376151711744, (21331347 : ℚ) / 576460752303423488⟩, ⟨(-25252075 : ℚ) / 1152921504606846976, (1578255 : ℚ) / 72057594037927936⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state13, box13⟩

end ABCFlow.Leg8Tangent.Q0
