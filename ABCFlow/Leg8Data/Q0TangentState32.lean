/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7821635 : ℚ) / 1152921504606846976, (3910813 : ℚ) / 576460752303423488⟩, ⟨(-2324873 : ℚ) / 576460752303423488, (4649739 : ℚ) / 1152921504606846976⟩, ⟨(-1331597 : ℚ) / 1152921504606846976, (665799 : ℚ) / 576460752303423488⟩], ![⟨(-346082661 : ℚ) / 288230376151711744, (346082675 : ℚ) / 288230376151711744⟩, ⟨(-93942661 : ℚ) / 144115188075855872, (751541311 : ℚ) / 1152921504606846976⟩, ⟨(-76380901 : ℚ) / 576460752303423488, (76380901 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state32, box32⟩

end ABCFlow.Leg8Tangent.Q0
