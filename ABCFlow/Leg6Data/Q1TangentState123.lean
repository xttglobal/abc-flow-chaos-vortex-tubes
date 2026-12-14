/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-799471778453 : ℚ) / 1152921504606846976, (199867945993 : ℚ) / 288230376151711744⟩, ⟨(-16763281425 : ℚ) / 576460752303423488, (33526562965 : ℚ) / 1152921504606846976⟩, ⟨(-1518074373 : ℚ) / 72057594037927936, (24289189969 : ℚ) / 1152921504606846976⟩], ![⟨(-1588217402235 : ℚ) / 144115188075855872, (12705739212429 : ℚ) / 1152921504606846976⟩, ⟨(-171149118687 : ℚ) / 576460752303423488, (342298237297 : ℚ) / 1152921504606846976⟩, ⟨(-158874024173 : ℚ) / 1152921504606846976, (39718506043 : ℚ) / 288230376151711744⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state123, box123⟩

end ABCFlow.Leg6Tangent.Q1
