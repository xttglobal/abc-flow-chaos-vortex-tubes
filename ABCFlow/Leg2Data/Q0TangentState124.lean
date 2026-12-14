/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-896583113229 : ℚ) / 288230376151711744, (3586332452431 : ℚ) / 1152921504606846976⟩, ⟨(-5851450551 : ℚ) / 9007199254740992, (187246417633 : ℚ) / 288230376151711744⟩, ⟨(-233406876767 : ℚ) / 1152921504606846976, (233406876775 : ℚ) / 1152921504606846976⟩], ![⟨(-3146516271597 : ℚ) / 144115188075855872, (12586065086537 : ℚ) / 576460752303423488⟩, ⟨(-2577193875977 : ℚ) / 576460752303423488, (5154387751973 : ℚ) / 1152921504606846976⟩, ⟨(-790410846079 : ℚ) / 576460752303423488, (1580821692175 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state124, box124⟩

end ABCFlow.Leg2Tangent.Q0
