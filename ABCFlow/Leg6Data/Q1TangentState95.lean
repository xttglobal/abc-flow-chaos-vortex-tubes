/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-11112063621 : ℚ) / 1152921504606846976, (11112063635 : ℚ) / 1152921504606846976⟩, ⟨(-6892853375 : ℚ) / 576460752303423488, (13785706871 : ℚ) / 1152921504606846976⟩, ⟨(-40860261 : ℚ) / 144115188075855872, (163441043 : ℚ) / 576460752303423488⟩], ![⟨(-197448454767 : ℚ) / 1152921504606846976, (98724227311 : ℚ) / 576460752303423488⟩, ⟨(-220390906145 : ℚ) / 1152921504606846976, (220390906065 : ℚ) / 1152921504606846976⟩, ⟨(-5226594311 : ℚ) / 1152921504606846976, (653324289 : ℚ) / 144115188075855872⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state95, box95⟩

end ABCFlow.Leg6Tangent.Q1
