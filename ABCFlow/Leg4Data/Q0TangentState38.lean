/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-25019461 : ℚ) / 1152921504606846976, (12509699 : ℚ) / 576460752303423488⟩, ⟨(-8004793 : ℚ) / 1152921504606846976, (8004771 : ℚ) / 1152921504606846976⟩, ⟨(-3739811 : ℚ) / 1152921504606846976, (1869905 : ℚ) / 576460752303423488⟩], ![⟨(-2269651051 : ℚ) / 576460752303423488, (2269651037 : ℚ) / 576460752303423488⟩, ⟨(-266641443 : ℚ) / 288230376151711744, (1066565763 : ℚ) / 1152921504606846976⟩, ⟨(-301145763 : ℚ) / 1152921504606846976, (75286441 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state38, box38⟩

end ABCFlow.Leg4Tangent.Q0
