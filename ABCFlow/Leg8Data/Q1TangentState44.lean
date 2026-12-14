/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-123482967 : ℚ) / 1152921504606846976, (61741493 : ℚ) / 576460752303423488⟩, ⟨(-26785399 : ℚ) / 1152921504606846976, (26785395 : ℚ) / 1152921504606846976⟩, ⟨(-4809343 : ℚ) / 288230376151711744, (19237373 : ℚ) / 1152921504606846976⟩], ![⟨(-13065652707 : ℚ) / 1152921504606846976, (3266413209 : ℚ) / 288230376151711744⟩, ⟨(-340638563 : ℚ) / 288230376151711744, (1362554259 : ℚ) / 1152921504606846976⟩, ⟨(-145390205 : ℚ) / 288230376151711744, (581560819 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state44, box44⟩

end ABCFlow.Leg8Tangent.Q1
