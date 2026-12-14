/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-320052472289 : ℚ) / 1152921504606846976, (40006558967 : ℚ) / 144115188075855872⟩, ⟨(-1377196063 : ℚ) / 18014398509481984, (88140548035 : ℚ) / 1152921504606846976⟩, ⟨(-59153316023 : ℚ) / 1152921504606846976, (29576658009 : ℚ) / 576460752303423488⟩], ![⟨(-602903093499 : ℚ) / 288230376151711744, (602903094251 : ℚ) / 288230376151711744⟩, ⟨(-635761065377 : ℚ) / 1152921504606846976, (317880532689 : ℚ) / 576460752303423488⟩, ⟨(-426250302817 : ℚ) / 1152921504606846976, (213125151409 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state87, box87⟩

end ABCFlow.Leg8Tangent.Q0
