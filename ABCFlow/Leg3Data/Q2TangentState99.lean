/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-584121499707 : ℚ) / 1152921504606846976, (146030373939 : ℚ) / 288230376151711744⟩, ⟨(-80649355203 : ℚ) / 1152921504606846976, (80649355195 : ℚ) / 1152921504606846976⟩, ⟨(-54687808997 : ℚ) / 1152921504606846976, (27343904499 : ℚ) / 576460752303423488⟩], ![⟨(-1349701740487 : ℚ) / 288230376151711744, (2699403481187 : ℚ) / 576460752303423488⟩, ⟨(-83117822603 : ℚ) / 144115188075855872, (664942580819 : ℚ) / 1152921504606846976⟩, ⟨(-108214812427 : ℚ) / 288230376151711744, (108214812427 : ℚ) / 288230376151711744⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state99, box99⟩

end ABCFlow.Leg3Tangent.Q2
