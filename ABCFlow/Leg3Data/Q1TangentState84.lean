/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-18269103959 : ℚ) / 144115188075855872, (146152832487 : ℚ) / 1152921504606846976⟩, ⟨(-13866324079 : ℚ) / 288230376151711744, (27732648157 : ℚ) / 576460752303423488⟩, ⟨(-51451800277 : ℚ) / 1152921504606846976, (51451800281 : ℚ) / 1152921504606846976⟩], ![⟨(-43053025473 : ℚ) / 36028797018963968, (1377696815979 : ℚ) / 1152921504606846976⟩, ⟨(-62031684041 : ℚ) / 144115188075855872, (496253472329 : ℚ) / 1152921504606846976⟩, ⟨(-459820784093 : ℚ) / 1152921504606846976, (114955196023 : ℚ) / 288230376151711744⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state84, box84⟩

end ABCFlow.Leg3Tangent.Q1
