/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-1823163 : ℚ) / 288230376151711744, (3646311 : ℚ) / 576460752303423488⟩, ⟨(-1194653 : ℚ) / 288230376151711744, (1194643 : ℚ) / 288230376151711744⟩, ⟨(-334487 : ℚ) / 288230376151711744, (1337947 : ℚ) / 1152921504606846976⟩], ![⟨(-1360408817 : ℚ) / 1152921504606846976, (1360408815 : ℚ) / 1152921504606846976⟩, ⟨(-826132349 : ℚ) / 1152921504606846976, (413066179 : ℚ) / 576460752303423488⟩, ⟨(-85460293 : ℚ) / 576460752303423488, (85460293 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state32, box32⟩

end ABCFlow.Leg7Tangent.Q0
