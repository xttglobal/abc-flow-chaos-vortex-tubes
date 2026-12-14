/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-273068826403 : ℚ) / 576460752303423488, (273068825919 : ℚ) / 576460752303423488⟩, ⟨(-62605474377 : ℚ) / 1152921504606846976, (62605474361 : ℚ) / 1152921504606846976⟩, ⟨(-46399851683 : ℚ) / 1152921504606846976, (23199925849 : ℚ) / 576460752303423488⟩], ![⟨(-5083874616593 : ℚ) / 1152921504606846976, (5083874620087 : ℚ) / 1152921504606846976⟩, ⟨(-546608791721 : ℚ) / 1152921504606846976, (546608791725 : ℚ) / 1152921504606846976⟩, ⟨(-399571642981 : ℚ) / 1152921504606846976, (199785821489 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state95, box95⟩

end ABCFlow.Leg3Tangent.Q0
