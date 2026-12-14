/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-9244904241 : ℚ) / 288230376151711744, (18489809007 : ℚ) / 576460752303423488⟩, ⟨(-37344724077 : ℚ) / 1152921504606846976, (37344724093 : ℚ) / 1152921504606846976⟩, ⟨(-35225740333 : ℚ) / 1152921504606846976, (35225740333 : ℚ) / 1152921504606846976⟩], ![⟨(-175834519243 : ℚ) / 576460752303423488, (351669037149 : ℚ) / 1152921504606846976⟩, ⟨(-306817929267 : ℚ) / 1152921504606846976, (38352241157 : ℚ) / 144115188075855872⟩, ⟨(-71923818059 : ℚ) / 288230376151711744, (287695272237 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state76, box76⟩

end ABCFlow.Leg4Tangent.Q1
