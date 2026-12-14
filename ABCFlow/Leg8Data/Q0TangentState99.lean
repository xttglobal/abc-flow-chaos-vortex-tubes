/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-25479386809 : ℚ) / 36028797018963968, (815340376645 : ℚ) / 1152921504606846976⟩, ⟨(-28909173247 : ℚ) / 288230376151711744, (115636692993 : ℚ) / 1152921504606846976⟩, ⟨(-19567278213 : ℚ) / 288230376151711744, (4891819553 : ℚ) / 72057594037927936⟩], ![⟨(-6043996161263 : ℚ) / 1152921504606846976, (755499521003 : ℚ) / 144115188075855872⟩, ⟨(-383267852077 : ℚ) / 576460752303423488, (766535704155 : ℚ) / 1152921504606846976⟩, ⟨(-248759056219 : ℚ) / 576460752303423488, (497518112439 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state99, box99⟩

end ABCFlow.Leg8Tangent.Q0
