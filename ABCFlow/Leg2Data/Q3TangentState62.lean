/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-3624835203 : ℚ) / 576460752303423488, (7249670393 : ℚ) / 1152921504606846976⟩, ⟨(-1079881501 : ℚ) / 288230376151711744, (4319526003 : ℚ) / 1152921504606846976⟩, ⟨(-39395171 : ℚ) / 9007199254740992, (5042581889 : ℚ) / 1152921504606846976⟩], ![⟨(-191950982285 : ℚ) / 1152921504606846976, (191950980717 : ℚ) / 1152921504606846976⟩, ⟨(-319422065 : ℚ) / 9007199254740992, (40886024317 : ℚ) / 1152921504606846976⟩, ⟨(-47063997795 : ℚ) / 1152921504606846976, (47063997795 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state62, box62⟩

end ABCFlow.Leg2Tangent.Q3
