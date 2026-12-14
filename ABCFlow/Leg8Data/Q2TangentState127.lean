/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-6658696406127 : ℚ) / 1152921504606846976, (6658696404557 : ℚ) / 1152921504606846976⟩, ⟨(-433897470139 : ℚ) / 576460752303423488, (867794940275 : ℚ) / 1152921504606846976⟩, ⟨(-29979462985 : ℚ) / 144115188075855872, (239835703877 : ℚ) / 1152921504606846976⟩], ![⟨(-40337881644025 : ℚ) / 1152921504606846976, (40337881643451 : ℚ) / 1152921504606846976⟩, ⟨(-5155547910485 : ℚ) / 1152921504606846976, (322221744405 : ℚ) / 72057594037927936⟩, ⟨(-701125892443 : ℚ) / 576460752303423488, (701125892441 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state127, box127⟩

end ABCFlow.Leg8Tangent.Q2
