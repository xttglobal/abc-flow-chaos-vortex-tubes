/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-190224095 : ℚ) / 1152921504606846976, (95111743 : ℚ) / 576460752303423488⟩, ⟨(-20215973 : ℚ) / 576460752303423488, (40431919 : ℚ) / 1152921504606846976⟩, ⟨(-15478359 : ℚ) / 576460752303423488, (7739179 : ℚ) / 288230376151711744⟩], ![⟨(-19246337169 : ℚ) / 1152921504606846976, (19246337233 : ℚ) / 1152921504606846976⟩, ⟨(-451172321 : ℚ) / 288230376151711744, (902344643 : ℚ) / 576460752303423488⟩, ⟨(-853415183 : ℚ) / 1152921504606846976, (53338449 : ℚ) / 72057594037927936⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state46, box46⟩

end ABCFlow.Leg7Tangent.Q1
