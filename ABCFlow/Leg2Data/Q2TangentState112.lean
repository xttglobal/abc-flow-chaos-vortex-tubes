/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-5362537229 : ℚ) / 18014398509481984, (10725074487 : ℚ) / 36028797018963968⟩, ⟨(-427124525481 : ℚ) / 1152921504606846976, (427124525475 : ℚ) / 1152921504606846976⟩, ⟨(-87139136361 : ℚ) / 288230376151711744, (348556545463 : ℚ) / 1152921504606846976⟩], ![⟨(-2662355310185 : ℚ) / 1152921504606846976, (2662355310133 : ℚ) / 1152921504606846976⟩, ⟨(-1502067888953 : ℚ) / 576460752303423488, (1502067888959 : ℚ) / 576460752303423488⟩, ⟨(-1187589234937 : ℚ) / 576460752303423488, (2375178469879 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state112, box112⟩

end ABCFlow.Leg2Tangent.Q2
