/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-1015005836661 : ℚ) / 1152921504606846976, (253751458855 : ℚ) / 288230376151711744⟩, ⟨(-248547949835 : ℚ) / 288230376151711744, (62136987457 : ℚ) / 72057594037927936⟩, ⟨(-620252421881 : ℚ) / 1152921504606846976, (155063105463 : ℚ) / 288230376151711744⟩], ![⟨(-3359374056723 : ℚ) / 576460752303423488, (6718748113505 : ℚ) / 1152921504606846976⟩, ⟨(-782672948497 : ℚ) / 144115188075855872, (3130691793999 : ℚ) / 576460752303423488⟩, ⟨(-3826814999429 : ℚ) / 1152921504606846976, (239175937467 : ℚ) / 72057594037927936⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state116, box116⟩

end ABCFlow.Leg7Tangent.Q0
