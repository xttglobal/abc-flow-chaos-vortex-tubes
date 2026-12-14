/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12224997 : ℚ) / 1152921504606846976, (12224989 : ℚ) / 1152921504606846976⟩, ⟨(-1634637 : ℚ) / 288230376151711744, (1634635 : ℚ) / 288230376151711744⟩, ⟨(-263705 : ℚ) / 144115188075855872, (263705 : ℚ) / 144115188075855872⟩], ![⟨(-1060743895 : ℚ) / 576460752303423488, (1060743915 : ℚ) / 576460752303423488⟩, ⟨(-502755505 : ℚ) / 576460752303423488, (1005511025 : ℚ) / 1152921504606846976⟩, ⟨(-113236733 : ℚ) / 576460752303423488, (113236733 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state34, box34⟩

end ABCFlow.Leg7Tangent.Q3
