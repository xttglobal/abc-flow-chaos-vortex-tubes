/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-474537379147 : ℚ) / 1152921504606846976, (7414646537 : ℚ) / 18014398509481984⟩, ⟨(-87795238789 : ℚ) / 1152921504606846976, (43897619397 : ℚ) / 576460752303423488⟩, ⟨(-12988924651 : ℚ) / 288230376151711744, (51955698601 : ℚ) / 1152921504606846976⟩], ![⟨(-445822597567 : ℚ) / 144115188075855872, (1783290392387 : ℚ) / 576460752303423488⟩, ⟨(-315896106265 : ℚ) / 576460752303423488, (315896106265 : ℚ) / 576460752303423488⟩, ⟨(-93207410051 : ℚ) / 288230376151711744, (372829640205 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state90, box90⟩

end ABCFlow.Leg8Tangent.Q0
