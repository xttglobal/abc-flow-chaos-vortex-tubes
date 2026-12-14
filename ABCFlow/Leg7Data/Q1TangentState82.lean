/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-158288341673 : ℚ) / 1152921504606846976, (158288339703 : ℚ) / 1152921504606846976⟩, ⟨(-35085954157 : ℚ) / 576460752303423488, (70171908305 : ℚ) / 1152921504606846976⟩, ⟨(-46982645789 : ℚ) / 576460752303423488, (5872830723 : ℚ) / 72057594037927936⟩], ![⟨(-79365833999 : ℚ) / 72057594037927936, (634926672097 : ℚ) / 576460752303423488⟩, ⟨(-536176462773 : ℚ) / 1152921504606846976, (536176462773 : ℚ) / 1152921504606846976⟩, ⟨(-358309200517 : ℚ) / 576460752303423488, (358309200521 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state82, box82⟩

end ABCFlow.Leg7Tangent.Q1
