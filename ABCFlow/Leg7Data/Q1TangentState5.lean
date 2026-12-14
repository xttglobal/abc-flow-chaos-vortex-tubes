/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-331 : ℚ) / 9007199254740992, (21183 : ℚ) / 576460752303423488⟩, ⟨(-8337 : ℚ) / 288230376151711744, (33347 : ℚ) / 1152921504606846976⟩, ⟨(-35057 : ℚ) / 1152921504606846976, (2191 : ℚ) / 72057594037927936⟩], ![⟨(-4703635 : ℚ) / 576460752303423488, (2351817 : ℚ) / 288230376151711744⟩, ⟨(-7438931 : ℚ) / 1152921504606846976, (7438931 : ℚ) / 1152921504606846976⟩, ⟨(-7827261 : ℚ) / 1152921504606846976, (1956815 : ℚ) / 288230376151711744⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state5, box5⟩

end ABCFlow.Leg7Tangent.Q1
