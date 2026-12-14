/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-7366960499 : ℚ) / 576460752303423488, (14733919633 : ℚ) / 1152921504606846976⟩, ⟨(-2691031979 : ℚ) / 144115188075855872, (21528255825 : ℚ) / 1152921504606846976⟩, ⟨(-18362965893 : ℚ) / 1152921504606846976, (18362965895 : ℚ) / 1152921504606846976⟩], ![⟨(-47060158313 : ℚ) / 288230376151711744, (94120316875 : ℚ) / 576460752303423488⟩, ⟨(-84660479887 : ℚ) / 576460752303423488, (169320959775 : ℚ) / 1152921504606846976⟩, ⟨(-71750093005 : ℚ) / 576460752303423488, (143500186013 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state69, box69⟩

end ABCFlow.N0ReturnTangent.Q2
