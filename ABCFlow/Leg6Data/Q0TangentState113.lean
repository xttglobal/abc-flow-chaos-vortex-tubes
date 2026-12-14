/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-275238117079 : ℚ) / 1152921504606846976, (4300595613 : ℚ) / 18014398509481984⟩, ⟨(-26277335463 : ℚ) / 1152921504606846976, (13138667863 : ℚ) / 576460752303423488⟩, ⟨(-1092219601 : ℚ) / 1152921504606846976, (68263725 : ℚ) / 72057594037927936⟩], ![⟨(-4470434667031 : ℚ) / 1152921504606846976, (4470434666699 : ℚ) / 1152921504606846976⟩, ⟨(-102593251099 : ℚ) / 288230376151711744, (410373004391 : ℚ) / 1152921504606846976⟩, ⟨(-4532093661 : ℚ) / 576460752303423488, (4532093661 : ℚ) / 576460752303423488⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state113, box113⟩

end ABCFlow.Leg6Tangent.Q0
