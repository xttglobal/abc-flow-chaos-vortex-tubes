/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-26423 : ℚ) / 576460752303423488, (26423 : ℚ) / 576460752303423488⟩, ⟨(-41547 : ℚ) / 1152921504606846976, (41547 : ℚ) / 1152921504606846976⟩, ⟨(-44699 : ℚ) / 1152921504606846976, (22349 : ℚ) / 576460752303423488⟩], ![⟨(-1420897 : ℚ) / 144115188075855872, (5683589 : ℚ) / 576460752303423488⟩, ⟨(-4493479 : ℚ) / 576460752303423488, (8986955 : ℚ) / 1152921504606846976⟩, ⟨(-1210055 : ℚ) / 144115188075855872, (9680441 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state6, box6⟩

end ABCFlow.Leg8Tangent.Q2
