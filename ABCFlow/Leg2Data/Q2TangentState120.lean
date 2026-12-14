/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2031039525599 : ℚ) / 1152921504606846976, (1015519763265 : ℚ) / 576460752303423488⟩, ⟨(-226560162429 : ℚ) / 288230376151711744, (906240649731 : ℚ) / 1152921504606846976⟩, ⟨(-316373802353 : ℚ) / 1152921504606846976, (2471670331 : ℚ) / 9007199254740992⟩], ![⟨(-7173350780685 : ℚ) / 576460752303423488, (224167211895 : ℚ) / 18014398509481984⟩, ⟨(-6266505262027 : ℚ) / 1152921504606846976, (1566626315511 : ℚ) / 288230376151711744⟩, ⟨(-1076179924059 : ℚ) / 576460752303423488, (269044981015 : ℚ) / 144115188075855872⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state120, box120⟩

end ABCFlow.Leg2Tangent.Q2
