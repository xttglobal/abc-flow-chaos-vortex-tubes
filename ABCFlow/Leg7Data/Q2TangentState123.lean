/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2225186801631 : ℚ) / 576460752303423488, (69537087581 : ℚ) / 18014398509481984⟩, ⟨(-171510408043 : ℚ) / 144115188075855872, (1372083264339 : ℚ) / 1152921504606846976⟩, ⟨(-254881822263 : ℚ) / 576460752303423488, (127440911131 : ℚ) / 288230376151711744⟩], ![⟨(-14240031213063 : ℚ) / 576460752303423488, (1780003901749 : ℚ) / 72057594037927936⟩, ⟨(-8616520573401 : ℚ) / 1152921504606846976, (8616520573459 : ℚ) / 1152921504606846976⟩, ⟨(-3152878892339 : ℚ) / 1152921504606846976, (98527465387 : ℚ) / 36028797018963968⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state123, box123⟩

end ABCFlow.Leg7Tangent.Q2
