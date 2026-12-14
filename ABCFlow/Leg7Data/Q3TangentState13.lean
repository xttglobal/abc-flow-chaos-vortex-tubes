/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-259171 : ℚ) / 1152921504606846976, (64793 : ℚ) / 288230376151711744⟩, ⟨(-45603 : ℚ) / 288230376151711744, (91205 : ℚ) / 576460752303423488⟩, ⟨(-107837 : ℚ) / 1152921504606846976, (53917 : ℚ) / 576460752303423488⟩], ![⟨(-14771039 : ℚ) / 288230376151711744, (59084157 : ℚ) / 1152921504606846976⟩, ⟨(-5211453 : ℚ) / 144115188075855872, (10422907 : ℚ) / 288230376151711744⟩, ⟨(-24703977 : ℚ) / 1152921504606846976, (24703979 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state13, box13⟩

end ABCFlow.Leg7Tangent.Q3
