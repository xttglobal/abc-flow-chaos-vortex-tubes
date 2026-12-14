/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-2209533639559 : ℚ) / 1152921504606846976, (2209533637433 : ℚ) / 1152921504606846976⟩, ⟨(-672635767293 : ℚ) / 576460752303423488, (1345271534559 : ℚ) / 1152921504606846976⟩, ⟨(-35340386571 : ℚ) / 72057594037927936, (565446185117 : ℚ) / 1152921504606846976⟩], ![⟨(-14237521996519 : ℚ) / 1152921504606846976, (3559380499181 : ℚ) / 288230376151711744⟩, ⟨(-4224977229829 : ℚ) / 576460752303423488, (4224977229839 : ℚ) / 576460752303423488⟩, ⟨(-3493328490451 : ℚ) / 1152921504606846976, (1746664245233 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state119, box119⟩

end ABCFlow.Leg7Tangent.Q1
