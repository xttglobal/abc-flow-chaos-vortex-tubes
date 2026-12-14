/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-2382676221 : ℚ) / 72057594037927936, (19061409415 : ℚ) / 576460752303423488⟩, ⟨(-15029630077 : ℚ) / 576460752303423488, (3757407517 : ℚ) / 144115188075855872⟩, ⟨(-16727170267 : ℚ) / 576460752303423488, (33454340537 : ℚ) / 1152921504606846976⟩], ![⟨(-95515198385 : ℚ) / 288230376151711744, (382060793617 : ℚ) / 1152921504606846976⟩, ⟨(-33859758227 : ℚ) / 144115188075855872, (270878065805 : ℚ) / 1152921504606846976⟩, ⟨(-299850116535 : ℚ) / 1152921504606846976, (299850116537 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state76, box76⟩

end ABCFlow.Leg3Tangent.Q2
