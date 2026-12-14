/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-690328224329 : ℚ) / 288230376151711744, (2761312897255 : ℚ) / 1152921504606846976⟩, ⟨(-52989580915 : ℚ) / 72057594037927936, (423916647331 : ℚ) / 576460752303423488⟩, ⟨(-35406340197 : ℚ) / 144115188075855872, (283250721589 : ℚ) / 1152921504606846976⟩], ![⟨(-19491433269875 : ℚ) / 1152921504606846976, (19491433269041 : ℚ) / 1152921504606846976⟩, ⟨(-2933853723655 : ℚ) / 576460752303423488, (2933853723639 : ℚ) / 576460752303423488⟩, ⟨(-1929453052407 : ℚ) / 1152921504606846976, (1929453052385 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state122, box122⟩

end ABCFlow.Leg2Tangent.Q3
