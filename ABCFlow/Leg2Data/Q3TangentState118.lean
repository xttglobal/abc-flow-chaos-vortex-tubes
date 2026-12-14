/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-348761305515 : ℚ) / 288230376151711744, (1395045222031 : ℚ) / 1152921504606846976⟩, ⟨(-868528900827 : ℚ) / 1152921504606846976, (868528900851 : ℚ) / 1152921504606846976⟩, ⟨(-332083509459 : ℚ) / 1152921504606846976, (10377609671 : ℚ) / 36028797018963968⟩], ![⟨(-1241243997695 : ℚ) / 144115188075855872, (4964975990469 : ℚ) / 576460752303423488⟩, ⟨(-6021987418173 : ℚ) / 1152921504606846976, (6021987418143 : ℚ) / 1152921504606846976⟩, ⟨(-1131873630459 : ℚ) / 576460752303423488, (565936815223 : ℚ) / 288230376151711744⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state118, box118⟩

end ABCFlow.Leg2Tangent.Q3
