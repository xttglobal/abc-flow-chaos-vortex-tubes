/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-137892275 : ℚ) / 576460752303423488, (275784577 : ℚ) / 1152921504606846976⟩, ⟨(-56623773 : ℚ) / 1152921504606846976, (56623769 : ℚ) / 1152921504606846976⟩, ⟨(-49075309 : ℚ) / 1152921504606846976, (12268827 : ℚ) / 288230376151711744⟩], ![⟨(-29926641513 : ℚ) / 1152921504606846976, (14963320789 : ℚ) / 576460752303423488⟩, ⟨(-438753859 : ℚ) / 288230376151711744, (1755015433 : ℚ) / 1152921504606846976⟩, ⟨(-253450963 : ℚ) / 288230376151711744, (1013803851 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state49, box49⟩

end ABCFlow.Leg4Tangent.Q2
