/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-199095414991 : ℚ) / 1152921504606846976, (199095416547 : ℚ) / 1152921504606846976⟩, ⟨(-29047517655 : ℚ) / 1152921504606846976, (29047517953 : ℚ) / 1152921504606846976⟩, ⟨(-636408017 : ℚ) / 1152921504606846976, (39775501 : ℚ) / 72057594037927936⟩], ![⟨(-404911441447 : ℚ) / 144115188075855872, (809822882833 : ℚ) / 288230376151711744⟩, ⟨(-459293158403 : ℚ) / 1152921504606846976, (229646579199 : ℚ) / 576460752303423488⟩, ⟨(-3020248497 : ℚ) / 576460752303423488, (3020248497 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state111, box111⟩

end ABCFlow.Leg6Tangent.Q0
