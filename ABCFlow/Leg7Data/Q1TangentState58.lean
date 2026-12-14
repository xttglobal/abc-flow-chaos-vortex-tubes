/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1763151115 : ℚ) / 576460752303423488, (3526298491 : ℚ) / 1152921504606846976⟩, ⟨(-1538514913 : ℚ) / 1152921504606846976, (1538514895 : ℚ) / 1152921504606846976⟩, ⟨(-643913331 : ℚ) / 576460752303423488, (321956665 : ℚ) / 288230376151711744⟩], ![⟨(-36029647897 : ℚ) / 288230376151711744, (144118591973 : ℚ) / 1152921504606846976⟩, ⟨(-8001572031 : ℚ) / 576460752303423488, (125024563 : ℚ) / 9007199254740992⟩, ⟨(-6408266049 : ℚ) / 576460752303423488, (12816532097 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state58, box58⟩

end ABCFlow.Leg7Tangent.Q1
