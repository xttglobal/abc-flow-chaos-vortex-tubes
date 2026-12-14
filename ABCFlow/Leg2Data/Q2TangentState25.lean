/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1580903 : ℚ) / 1152921504606846976, (790457 : ℚ) / 576460752303423488⟩, ⟨(-4877 : ℚ) / 4503599627370496, (1248521 : ℚ) / 1152921504606846976⟩, ⟨(-60339 : ℚ) / 288230376151711744, (60339 : ℚ) / 288230376151711744⟩], ![⟨(-377687447 : ℚ) / 1152921504606846976, (47210931 : ℚ) / 144115188075855872⟩, ⟨(-297049867 : ℚ) / 1152921504606846976, (297049865 : ℚ) / 1152921504606846976⟩, ⟨(-51172137 : ℚ) / 1152921504606846976, (51172137 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state25, box25⟩

end ABCFlow.Leg2Tangent.Q2
