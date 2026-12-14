/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-418049483079 : ℚ) / 1152921504606846976, (418049482383 : ℚ) / 1152921504606846976⟩, ⟨(-44126405339 : ℚ) / 576460752303423488, (22063202671 : ℚ) / 288230376151711744⟩, ⟨(-26588141337 : ℚ) / 576460752303423488, (53176282671 : ℚ) / 1152921504606846976⟩], ![⟨(-3144355570331 : ℚ) / 1152921504606846976, (3144355574115 : ℚ) / 1152921504606846976⟩, ⟨(-4967095511 : ℚ) / 9007199254740992, (4967095511 : ℚ) / 9007199254740992⟩, ⟨(-191188202435 : ℚ) / 576460752303423488, (382376404871 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state89, box89⟩

end ABCFlow.Leg8Tangent.Q0
