/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-569115018963 : ℚ) / 1152921504606846976, (284557509695 : ℚ) / 576460752303423488⟩, ⟨(-162485942357 : ℚ) / 288230376151711744, (324971884711 : ℚ) / 576460752303423488⟩, ⟨(-411617500527 : ℚ) / 1152921504606846976, (411617500499 : ℚ) / 1152921504606846976⟩], ![⟨(-1948380604419 : ℚ) / 576460752303423488, (60886893897 : ℚ) / 18014398509481984⟩, ⟨(-2086760306215 : ℚ) / 576460752303423488, (4173520612437 : ℚ) / 1152921504606846976⟩, ⟨(-1292015634517 : ℚ) / 576460752303423488, (2584031269061 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state114, box114⟩

end ABCFlow.N0ReturnTangent.Q1
