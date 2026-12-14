/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-209853 : ℚ) / 1152921504606846976, (3279 : ℚ) / 18014398509481984⟩, ⟨(-154449 : ℚ) / 1152921504606846976, (154451 : ℚ) / 1152921504606846976⟩, ⟨(-51675 : ℚ) / 576460752303423488, (103353 : ℚ) / 1152921504606846976⟩], ![⟨(-11947613 : ℚ) / 288230376151711744, (23895227 : ℚ) / 576460752303423488⟩, ⟨(-35269637 : ℚ) / 1152921504606846976, (4408705 : ℚ) / 144115188075855872⟩, ⟨(-11828119 : ℚ) / 576460752303423488, (1478515 : ℚ) / 72057594037927936⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state12, box12⟩

end ABCFlow.Leg7Tangent.Q2
