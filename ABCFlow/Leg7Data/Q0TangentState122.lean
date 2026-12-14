/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1901245507581 : ℚ) / 576460752303423488, (950622753413 : ℚ) / 288230376151711744⟩, ⟨(-1407165690469 : ℚ) / 1152921504606846976, (1407165690423 : ℚ) / 1152921504606846976⟩, ⟨(-265731470567 : ℚ) / 576460752303423488, (531462941111 : ℚ) / 1152921504606846976⟩], ![⟨(-12133764680509 : ℚ) / 576460752303423488, (24267529361007 : ℚ) / 1152921504606846976⟩, ⟨(-8807135398925 : ℚ) / 1152921504606846976, (8807135398973 : ℚ) / 1152921504606846976⟩, ⟨(-3275157312749 : ℚ) / 1152921504606846976, (1637578656393 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state122, box122⟩

end ABCFlow.Leg7Tangent.Q0
