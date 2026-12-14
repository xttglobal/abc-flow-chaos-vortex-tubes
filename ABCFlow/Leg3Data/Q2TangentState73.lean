/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-5125044647 : ℚ) / 288230376151711744, (10250088875 : ℚ) / 576460752303423488⟩, ⟨(-27863511293 : ℚ) / 1152921504606846976, (13931755637 : ℚ) / 576460752303423488⟩, ⟨(-21331287615 : ℚ) / 1152921504606846976, (21331287617 : ℚ) / 1152921504606846976⟩], ![⟨(-231562021481 : ℚ) / 1152921504606846976, (231562021579 : ℚ) / 1152921504606846976⟩, ⟨(-251651863415 : ℚ) / 1152921504606846976, (251651863405 : ℚ) / 1152921504606846976⟩, ⟨(-191400476465 : ℚ) / 1152921504606846976, (95700238233 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state73, box73⟩

end ABCFlow.Leg3Tangent.Q2
