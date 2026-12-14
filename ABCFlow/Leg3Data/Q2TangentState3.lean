/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-19405 : ℚ) / 1152921504606846976, (9703 : ℚ) / 576460752303423488⟩, ⟨(-17561 : ℚ) / 1152921504606846976, (17559 : ℚ) / 1152921504606846976⟩, ⟨(-7931 : ℚ) / 576460752303423488, (15861 : ℚ) / 1152921504606846976⟩], ![⟨(-4990849 : ℚ) / 1152921504606846976, (38991 : ℚ) / 9007199254740992⟩, ⟨(-2265647 : ℚ) / 576460752303423488, (4531293 : ℚ) / 1152921504606846976⟩, ⟨(-4094467 : ℚ) / 1152921504606846976, (1023617 : ℚ) / 288230376151711744⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state3, box3⟩

end ABCFlow.Leg3Tangent.Q2
