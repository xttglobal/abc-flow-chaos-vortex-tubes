/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-4094831 : ℚ) / 576460752303423488, (8189693 : ℚ) / 1152921504606846976⟩, ⟨(-4326053 : ℚ) / 1152921504606846976, (2163025 : ℚ) / 576460752303423488⟩, ⟨(-1341637 : ℚ) / 1152921504606846976, (335409 : ℚ) / 288230376151711744⟩], ![⟨(-214601051 : ℚ) / 144115188075855872, (1716808433 : ℚ) / 1152921504606846976⟩, ⟨(-807097187 : ℚ) / 1152921504606846976, (807097197 : ℚ) / 1152921504606846976⟩, ⟨(-21444645 : ℚ) / 144115188075855872, (85778579 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state33, box33⟩

end ABCFlow.Leg3Tangent.Q1
