/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State151
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box151 : Fin 2 → JetChecker.Box := ![![⟨(-2624160235541 : ℚ) / 1152921504606846976, (2624160232917 : ℚ) / 1152921504606846976⟩, ⟨(-284976041529 : ℚ) / 1152921504606846976, (142488020767 : ℚ) / 576460752303423488⟩, ⟨(-67280592413 : ℚ) / 576460752303423488, (134561184831 : ℚ) / 1152921504606846976⟩], ![⟨(-27259805261221 : ℚ) / 1152921504606846976, (27259805260637 : ℚ) / 1152921504606846976⟩, ⟨(-1831915749663 : ℚ) / 1152921504606846976, (114494734353 : ℚ) / 72057594037927936⟩, ⟨(-206665745775 : ℚ) / 288230376151711744, (413331491549 : ℚ) / 576460752303423488⟩]]

def state151 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state151, box151⟩

end ABCFlow.Leg6Tangent.Q3
