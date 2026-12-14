/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-168108732915 : ℚ) / 288230376151711744, (336217464325 : ℚ) / 576460752303423488⟩, ⟨(-164276151025 : ℚ) / 1152921504606846976, (41069037753 : ℚ) / 288230376151711744⟩, ⟨(-37908080021 : ℚ) / 576460752303423488, (4738510003 : ℚ) / 72057594037927936⟩], ![⟨(-2807574098165 : ℚ) / 576460752303423488, (2807574097395 : ℚ) / 576460752303423488⟩, ⟨(-74151633877 : ℚ) / 72057594037927936, (296606535517 : ℚ) / 288230376151711744⟩, ⟨(-16173571863 : ℚ) / 36028797018963968, (517554299601 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state103, box103⟩

end ABCFlow.Leg4Tangent.Q0
