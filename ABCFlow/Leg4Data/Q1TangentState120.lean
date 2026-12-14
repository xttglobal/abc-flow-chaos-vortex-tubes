/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-884816803017 : ℚ) / 576460752303423488, (1769633607483 : ℚ) / 1152921504606846976⟩, ⟨(-1026385980133 : ℚ) / 1152921504606846976, (1026385980155 : ℚ) / 1152921504606846976⟩, ⟨(-194047079927 : ℚ) / 576460752303423488, (388094159863 : ℚ) / 1152921504606846976⟩], ![⟨(-12140450429919 : ℚ) / 1152921504606846976, (12140450428059 : ℚ) / 1152921504606846976⟩, ⟨(-3424556045093 : ℚ) / 576460752303423488, (6849112090185 : ℚ) / 1152921504606846976⟩, ⟨(-2544453250631 : ℚ) / 1152921504606846976, (636113312659 : ℚ) / 288230376151711744⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state120, box120⟩

end ABCFlow.Leg4Tangent.Q1
