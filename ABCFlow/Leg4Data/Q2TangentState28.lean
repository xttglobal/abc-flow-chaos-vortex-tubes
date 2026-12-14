/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2526773 : ℚ) / 1152921504606846976, (2526775 : ℚ) / 1152921504606846976⟩, ⟨(-1854129 : ℚ) / 1152921504606846976, (927063 : ℚ) / 576460752303423488⟩, ⟨(-406401 : ℚ) / 1152921504606846976, (3175 : ℚ) / 9007199254740992⟩], ![⟨(-326566293 : ℚ) / 576460752303423488, (40820787 : ℚ) / 72057594037927936⟩, ⟨(-467275839 : ℚ) / 1152921504606846976, (116818959 : ℚ) / 288230376151711744⟩, ⟨(-20740799 : ℚ) / 288230376151711744, (41481597 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state28, box28⟩

end ABCFlow.Leg4Tangent.Q2
