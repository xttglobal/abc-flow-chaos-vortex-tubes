/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-19133008691 : ℚ) / 576460752303423488, (19133008835 : ℚ) / 576460752303423488⟩, ⟨(-3778287103 : ℚ) / 144115188075855872, (30226296829 : ℚ) / 1152921504606846976⟩, ⟨(-1049822437 : ℚ) / 36028797018963968, (4199289747 : ℚ) / 144115188075855872⟩], ![⟨(-47981704057 : ℚ) / 144115188075855872, (383853631753 : ℚ) / 1152921504606846976⟩, ⟨(-68179123535 : ℚ) / 288230376151711744, (272716494123 : ℚ) / 1152921504606846976⟩, ⟨(-301477350047 : ℚ) / 1152921504606846976, (301477350033 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state76, box76⟩

end ABCFlow.Leg3Tangent.Q3
