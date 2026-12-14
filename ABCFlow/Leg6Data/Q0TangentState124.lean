/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-790233371669 : ℚ) / 1152921504606846976, (98779172201 : ℚ) / 144115188075855872⟩, ⟨(-41020710449 : ℚ) / 1152921504606846976, (41020710591 : ℚ) / 1152921504606846976⟩, ⟨(-29145465455 : ℚ) / 1152921504606846976, (29145465455 : ℚ) / 1152921504606846976⟩], ![⟨(-97730920491 : ℚ) / 9007199254740992, (12509557821941 : ℚ) / 1152921504606846976⟩, ⟨(-1548274137 : ℚ) / 4503599627370496, (396358179071 : ℚ) / 1152921504606846976⟩, ⟨(-47241531905 : ℚ) / 288230376151711744, (47241531905 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state124, box124⟩

end ABCFlow.Leg6Tangent.Q0
