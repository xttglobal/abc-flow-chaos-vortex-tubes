/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-45297485463 : ℚ) / 1152921504606846976, (45297486467 : ℚ) / 1152921504606846976⟩, ⟨(-18714433387 : ℚ) / 576460752303423488, (18714433395 : ℚ) / 576460752303423488⟩, ⟨(-10236669371 : ℚ) / 288230376151711744, (10236669371 : ℚ) / 288230376151711744⟩], ![⟨(-417546742973 : ℚ) / 1152921504606846976, (417546741695 : ℚ) / 1152921504606846976⟩, ⟨(-19205681341 : ℚ) / 72057594037927936, (307290901447 : ℚ) / 1152921504606846976⟩, ⟨(-334329845337 : ℚ) / 1152921504606846976, (334329845339 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state77, box77⟩

end ABCFlow.Leg4Tangent.Q1
