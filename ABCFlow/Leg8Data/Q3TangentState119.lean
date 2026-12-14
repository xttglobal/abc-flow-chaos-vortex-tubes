/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-2222654928557 : ℚ) / 1152921504606846976, (2222654928829 : ℚ) / 1152921504606846976⟩, ⟨(-1201059763925 : ℚ) / 1152921504606846976, (1201059763885 : ℚ) / 1152921504606846976⟩, ⟨(-440574223619 : ℚ) / 1152921504606846976, (110143555897 : ℚ) / 288230376151711744⟩], ![⟨(-3392751287299 : ℚ) / 288230376151711744, (848187821843 : ℚ) / 72057594037927936⟩, ⟨(-3584812626867 : ℚ) / 576460752303423488, (1792406313443 : ℚ) / 288230376151711744⟩, ⟨(-2587473648645 : ℚ) / 1152921504606846976, (2587473648665 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state119, box119⟩

end ABCFlow.Leg8Tangent.Q3
