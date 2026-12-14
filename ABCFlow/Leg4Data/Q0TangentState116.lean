/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-80965547875 : ℚ) / 144115188075855872, (647724382139 : ℚ) / 1152921504606846976⟩, ⟨(-343158327327 : ℚ) / 576460752303423488, (686316654671 : ℚ) / 1152921504606846976⟩, ⟨(-208566905257 : ℚ) / 576460752303423488, (417133810549 : ℚ) / 1152921504606846976⟩], ![⟨(-4635568816889 : ℚ) / 1152921504606846976, (2317784408233 : ℚ) / 576460752303423488⟩, ⟨(-4598409956423 : ℚ) / 1152921504606846976, (4598409956409 : ℚ) / 1152921504606846976⟩, ⟨(-2732137915247 : ℚ) / 1152921504606846976, (1366068957593 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state116, box116⟩

end ABCFlow.Leg4Tangent.Q0
