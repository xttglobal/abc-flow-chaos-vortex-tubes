/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2712566773 : ℚ) / 1152921504606846976, (678142227 : ℚ) / 288230376151711744⟩, ⟨(-1077928645 : ℚ) / 1152921504606846976, (1077928659 : ℚ) / 1152921504606846976⟩, ⟨(-875366113 : ℚ) / 1152921504606846976, (27355191 : ℚ) / 36028797018963968⟩], ![⟨(-30889034047 : ℚ) / 288230376151711744, (61778069201 : ℚ) / 576460752303423488⟩, ⟨(-741417113 : ℚ) / 72057594037927936, (5931336909 : ℚ) / 576460752303423488⟩, ⟨(-9038834229 : ℚ) / 1152921504606846976, (4519417115 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state57, box57⟩

end ABCFlow.Leg7Tangent.Q2
