/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4806557 : ℚ) / 1152921504606846976, (2403291 : ℚ) / 576460752303423488⟩, ⟨(-3420005 : ℚ) / 1152921504606846976, (26719 : ℚ) / 9007199254740992⟩, ⟨(-844005 : ℚ) / 1152921504606846976, (211001 : ℚ) / 288230376151711744⟩], ![⟨(-476467143 : ℚ) / 576460752303423488, (476467157 : ℚ) / 576460752303423488⟩, ⟨(-649958819 : ℚ) / 1152921504606846976, (649958843 : ℚ) / 1152921504606846976⟩, ⟨(-126238185 : ℚ) / 1152921504606846976, (126238185 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state30, box30⟩

end ABCFlow.Leg7Tangent.Q2
