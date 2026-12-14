/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-245651 : ℚ) / 288230376151711744, (982609 : ℚ) / 1152921504606846976⟩, ⟨(-792819 : ℚ) / 1152921504606846976, (792801 : ℚ) / 1152921504606846976⟩, ⟨(-19951 : ℚ) / 144115188075855872, (79805 : ℚ) / 576460752303423488⟩], ![⟨(-109447431 : ℚ) / 576460752303423488, (218894855 : ℚ) / 1152921504606846976⟩, ⟨(-176765645 : ℚ) / 1152921504606846976, (88382825 : ℚ) / 576460752303423488⟩, ⟨(-16869661 : ℚ) / 576460752303423488, (16869661 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state22, box22⟩

end ABCFlow.Leg7Tangent.Q0
