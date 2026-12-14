/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1082567 : ℚ) / 1152921504606846976, (541287 : ℚ) / 576460752303423488⟩, ⟨(-109215 : ℚ) / 144115188075855872, (54607 : ℚ) / 72057594037927936⟩, ⟨(-83661 : ℚ) / 576460752303423488, (83661 : ℚ) / 576460752303423488⟩], ![⟨(-263712177 : ℚ) / 1152921504606846976, (65928045 : ℚ) / 288230376151711744⟩, ⟨(-13306593 : ℚ) / 72057594037927936, (212905489 : ℚ) / 1152921504606846976⟩, ⟨(-589051 : ℚ) / 18014398509481984, (37699263 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state23, box23⟩

end ABCFlow.Leg2Tangent.Q0
