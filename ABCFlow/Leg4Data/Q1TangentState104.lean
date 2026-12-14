/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-622715756063 : ℚ) / 1152921504606846976, (622715760627 : ℚ) / 1152921504606846976⟩, ⟨(-195533101261 : ℚ) / 1152921504606846976, (195533101269 : ℚ) / 1152921504606846976⟩, ⟨(-41052833333 : ℚ) / 576460752303423488, (20526416667 : ℚ) / 288230376151711744⟩], ![⟨(-1296772530327 : ℚ) / 288230376151711744, (5187090115545 : ℚ) / 1152921504606846976⟩, ⟨(-349890490615 : ℚ) / 288230376151711744, (699780981227 : ℚ) / 576460752303423488⟩, ⟨(-554125991469 : ℚ) / 1152921504606846976, (554125991471 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state104, box104⟩

end ABCFlow.Leg4Tangent.Q1
