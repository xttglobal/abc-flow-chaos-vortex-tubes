/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-1505088199 : ℚ) / 576460752303423488, (1505088137 : ℚ) / 576460752303423488⟩, ⟨(-14832667 : ℚ) / 72057594037927936, (237322673 : ℚ) / 1152921504606846976⟩, ⟨(-226936553 : ℚ) / 1152921504606846976, (226936547 : ℚ) / 1152921504606846976⟩], ![⟨(-10998485903 : ℚ) / 144115188075855872, (87987887067 : ℚ) / 1152921504606846976⟩, ⟨(-2244852303 : ℚ) / 576460752303423488, (4489704601 : ℚ) / 1152921504606846976⟩, ⟨(-4333373215 : ℚ) / 1152921504606846976, (2166686605 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state65, box65⟩

end ABCFlow.Leg6Tangent.Q0
