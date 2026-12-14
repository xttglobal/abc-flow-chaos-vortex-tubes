/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-20356292173 : ℚ) / 1152921504606846976, (5089072989 : ℚ) / 288230376151711744⟩, ⟨(-27593335545 : ℚ) / 1152921504606846976, (27593335537 : ℚ) / 1152921504606846976⟩, ⟨(-21124845327 : ℚ) / 1152921504606846976, (5281211333 : ℚ) / 288230376151711744⟩], ![⟨(-229571971273 : ℚ) / 1152921504606846976, (229571972021 : ℚ) / 1152921504606846976⟩, ⟨(-1942227061 : ℚ) / 9007199254740992, (62151265957 : ℚ) / 288230376151711744⟩, ⟨(-189078964165 : ℚ) / 1152921504606846976, (189078964165 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state73, box73⟩

end ABCFlow.Leg3Tangent.Q0
