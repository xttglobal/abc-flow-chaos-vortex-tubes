/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-426919535473 : ℚ) / 1152921504606846976, (26682470881 : ℚ) / 72057594037927936⟩, ⟨(-204373009017 : ℚ) / 1152921504606846976, (102186504503 : ℚ) / 576460752303423488⟩, ⟨(-91393224209 : ℚ) / 1152921504606846976, (91393224215 : ℚ) / 1152921504606846976⟩], ![⟨(-3618515592639 : ℚ) / 1152921504606846976, (1809257795839 : ℚ) / 576460752303423488⟩, ⟨(-1491129775645 : ℚ) / 1152921504606846976, (1491129775631 : ℚ) / 1152921504606846976⟩, ⟨(-628941011889 : ℚ) / 1152921504606846976, (628941011891 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state104, box104⟩

end ABCFlow.Leg2Tangent.Q1
