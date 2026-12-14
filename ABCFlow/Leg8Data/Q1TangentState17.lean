/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-485745 : ℚ) / 1152921504606846976, (485745 : ℚ) / 1152921504606846976⟩, ⟨(-366293 : ℚ) / 1152921504606846976, (366293 : ℚ) / 1152921504606846976⟩, ⟨(-28125 : ℚ) / 288230376151711744, (56251 : ℚ) / 576460752303423488⟩], ![⟨(-106771545 : ℚ) / 1152921504606846976, (13346443 : ℚ) / 144115188075855872⟩, ⟨(-40291551 : ℚ) / 576460752303423488, (1259111 : ℚ) / 18014398509481984⟩, ⟨(-24528147 : ℚ) / 1152921504606846976, (24528147 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state17, box17⟩

end ABCFlow.Leg8Tangent.Q1
