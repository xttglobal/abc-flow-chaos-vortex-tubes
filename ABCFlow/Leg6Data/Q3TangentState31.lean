/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-35715541 : ℚ) / 1152921504606846976, (8928893 : ℚ) / 288230376151711744⟩, ⟨(-25221539 : ℚ) / 1152921504606846976, (6305389 : ℚ) / 288230376151711744⟩, ⟨(-2621811 : ℚ) / 144115188075855872, (20974487 : ℚ) / 1152921504606846976⟩], ![⟨(-789077243 : ℚ) / 1152921504606846976, (789077247 : ℚ) / 1152921504606846976⟩, ⟨(-633304501 : ℚ) / 1152921504606846976, (316652251 : ℚ) / 576460752303423488⟩, ⟨(-563264381 : ℚ) / 1152921504606846976, (4400503 : ℚ) / 9007199254740992⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state31, box31⟩

end ABCFlow.Leg6Tangent.Q3
