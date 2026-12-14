/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1176642097 : ℚ) / 1152921504606846976, (18385057 : ℚ) / 18014398509481984⟩, ⟨(-374688747 : ℚ) / 1152921504606846976, (374688757 : ℚ) / 1152921504606846976⟩, ⟨(-320269713 : ℚ) / 1152921504606846976, (320269713 : ℚ) / 1152921504606846976⟩], ![⟨(-82296603861 : ℚ) / 1152921504606846976, (20574150469 : ℚ) / 288230376151711744⟩, ⟨(-5193534601 : ℚ) / 1152921504606846976, (40574489 : ℚ) / 9007199254740992⟩, ⟨(-1976123673 : ℚ) / 576460752303423488, (1976123673 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state55, box55⟩

end ABCFlow.Leg4Tangent.Q1
