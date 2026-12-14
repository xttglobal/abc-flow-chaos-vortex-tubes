/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-18980421957 : ℚ) / 1152921504606846976, (296569093 : ℚ) / 18014398509481984⟩, ⟨(-28528738245 : ℚ) / 1152921504606846976, (28528738247 : ℚ) / 1152921504606846976⟩, ⟨(-686602593 : ℚ) / 36028797018963968, (21971282977 : ℚ) / 1152921504606846976⟩], ![⟨(-211250713935 : ℚ) / 1152921504606846976, (13203169581 : ℚ) / 72057594037927936⟩, ⟨(-241970676789 : ℚ) / 1152921504606846976, (241970676785 : ℚ) / 1152921504606846976⟩, ⟨(-185136103435 : ℚ) / 1152921504606846976, (185136103431 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state72, box72⟩

end ABCFlow.Leg2Tangent.Q3
