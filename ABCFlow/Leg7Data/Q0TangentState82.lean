/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-157657311929 : ℚ) / 1152921504606846976, (78828655369 : ℚ) / 576460752303423488⟩, ⟨(-69857468631 : ℚ) / 1152921504606846976, (4366091789 : ℚ) / 72057594037927936⟩, ⟨(-11679163303 : ℚ) / 144115188075855872, (93433306419 : ℚ) / 1152921504606846976⟩], ![⟨(-1263290923319 : ℚ) / 1152921504606846976, (1263290923385 : ℚ) / 1152921504606846976⟩, ⟨(-533021062753 : ℚ) / 1152921504606846976, (266510531375 : ℚ) / 576460752303423488⟩, ⟨(-711553548005 : ℚ) / 1152921504606846976, (711553548021 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state82, box82⟩

end ABCFlow.Leg7Tangent.Q0
