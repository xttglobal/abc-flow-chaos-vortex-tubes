/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-8190595 : ℚ) / 1152921504606846976, (4095295 : ℚ) / 576460752303423488⟩, ⟨(-4322725 : ℚ) / 1152921504606846976, (540339 : ℚ) / 144115188075855872⟩, ⟨(-1341021 : ℚ) / 1152921504606846976, (1341021 : ℚ) / 1152921504606846976⟩], ![⟨(-858417351 : ℚ) / 576460752303423488, (858417367 : ℚ) / 576460752303423488⟩, ⟨(-403137021 : ℚ) / 576460752303423488, (403137031 : ℚ) / 576460752303423488⟩, ⟨(-171377827 : ℚ) / 1152921504606846976, (42844457 : ℚ) / 288230376151711744⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state33, box33⟩

end ABCFlow.Leg3Tangent.Q0
