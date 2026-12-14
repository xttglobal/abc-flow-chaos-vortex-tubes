/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-236019 : ℚ) / 288230376151711744, (944077 : ℚ) / 1152921504606846976⟩, ⟨(-762443 : ℚ) / 1152921504606846976, (11913 : ℚ) / 18014398509481984⟩, ⟨(-73091 : ℚ) / 576460752303423488, (36545 : ℚ) / 288230376151711744⟩], ![⟨(-262214859 : ℚ) / 1152921504606846976, (131107429 : ℚ) / 576460752303423488⟩, ⟨(-211825067 : ℚ) / 1152921504606846976, (26478133 : ℚ) / 144115188075855872⟩, ⟨(-1173131 : ℚ) / 36028797018963968, (37540193 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state23, box23⟩

end ABCFlow.Leg4Tangent.Q0
