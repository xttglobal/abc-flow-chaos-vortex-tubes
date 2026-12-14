/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-655400147891 : ℚ) / 1152921504606846976, (81925018299 : ℚ) / 144115188075855872⟩, ⟨(-348982538433 : ℚ) / 576460752303423488, (348982538435 : ℚ) / 576460752303423488⟩, ⟨(-426940773339 : ℚ) / 1152921504606846976, (426940773337 : ℚ) / 1152921504606846976⟩], ![⟨(-4716508392357 : ℚ) / 1152921504606846976, (4716508393315 : ℚ) / 1152921504606846976⟩, ⟨(-587976001793 : ℚ) / 144115188075855872, (2351904007173 : ℚ) / 576460752303423488⟩, ⟨(-2813068556075 : ℚ) / 1152921504606846976, (2813068556069 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state116, box116⟩

end ABCFlow.Leg4Tangent.Q3
