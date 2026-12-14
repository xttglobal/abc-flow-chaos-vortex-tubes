/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-977539 : ℚ) / 144115188075855872, (7820315 : ℚ) / 1152921504606846976⟩, ⟨(-4652851 : ℚ) / 1152921504606846976, (2326423 : ℚ) / 576460752303423488⟩, ⟨(-1332161 : ℚ) / 1152921504606846976, (1332161 : ℚ) / 1152921504606846976⟩], ![⟨(-1384221739 : ℚ) / 1152921504606846976, (1384221755 : ℚ) / 1152921504606846976⟩, ⟨(-752211711 : ℚ) / 1152921504606846976, (752211719 : ℚ) / 1152921504606846976⟩, ⟨(-152910887 : ℚ) / 1152921504606846976, (152910887 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state32, box32⟩

end ABCFlow.Leg8Tangent.Q1
