/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1353998361591 : ℚ) / 576460752303423488, (2707996721879 : ℚ) / 1152921504606846976⟩, ⟨(-1422810417653 : ℚ) / 1152921504606846976, (177851302201 : ℚ) / 144115188075855872⟩, ⟨(-565527466967 : ℚ) / 1152921504606846976, (282763733471 : ℚ) / 576460752303423488⟩], ![⟨(-542184318017 : ℚ) / 36028797018963968, (2168737272069 : ℚ) / 144115188075855872⟩, ⟨(-557122610275 : ℚ) / 72057594037927936, (4456980882223 : ℚ) / 576460752303423488⟩, ⟨(-1743245243495 : ℚ) / 576460752303423488, (3486490487029 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state120, box120⟩

end ABCFlow.Leg7Tangent.Q0
