/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State159
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box159 : Fin 2 → JetChecker.Box := ![![⟨(-4286554598227 : ℚ) / 1152921504606846976, (4286554611321 : ℚ) / 1152921504606846976⟩, ⟨(-404400049519 : ℚ) / 1152921504606846976, (202200024787 : ℚ) / 576460752303423488⟩, ⟨(-261482754141 : ℚ) / 1152921504606846976, (261482754135 : ℚ) / 1152921504606846976⟩], ![⟨(-43514790594485 : ℚ) / 1152921504606846976, (43514790602407 : ℚ) / 1152921504606846976⟩, ⟨(-2358671960831 : ℚ) / 1152921504606846976, (2358671960865 : ℚ) / 1152921504606846976⟩, ⟨(-1415236584579 : ℚ) / 1152921504606846976, (1415236584581 : ℚ) / 1152921504606846976⟩]]

def state159 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state159, box159⟩

end ABCFlow.Leg6Tangent.Q2
