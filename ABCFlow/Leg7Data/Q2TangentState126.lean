/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-6690369054899 : ℚ) / 1152921504606846976, (6690369057627 : ℚ) / 1152921504606846976⟩, ⟨(-295994590717 : ℚ) / 288230376151711744, (1183978362863 : ℚ) / 1152921504606846976⟩, ⟨(-99426548607 : ℚ) / 288230376151711744, (198853097213 : ℚ) / 576460752303423488⟩], ![⟨(-21381465201531 : ℚ) / 576460752303423488, (42762930405681 : ℚ) / 1152921504606846976⟩, ⟨(-7425900656377 : ℚ) / 1152921504606846976, (1856475164107 : ℚ) / 288230376151711744⟩, ⟨(-76772675459 : ℚ) / 36028797018963968, (2456725614721 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state126, box126⟩

end ABCFlow.Leg7Tangent.Q2
