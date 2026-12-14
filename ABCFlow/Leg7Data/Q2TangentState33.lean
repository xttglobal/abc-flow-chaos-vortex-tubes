/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9463919 : ℚ) / 1152921504606846976, (9463963 : ℚ) / 1152921504606846976⟩, ⟨(-1401701 : ℚ) / 288230376151711744, (5606837 : ℚ) / 1152921504606846976⟩, ⟨(-1682155 : ℚ) / 1152921504606846976, (1682153 : ℚ) / 1152921504606846976⟩], ![⟨(-1705089391 : ℚ) / 1152921504606846976, (1705089439 : ℚ) / 1152921504606846976⟩, ⟨(-114627229 : ℚ) / 144115188075855872, (229254465 : ℚ) / 288230376151711744⟩, ⟨(-24686817 : ℚ) / 144115188075855872, (197494535 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state33, box33⟩

end ABCFlow.Leg7Tangent.Q2
