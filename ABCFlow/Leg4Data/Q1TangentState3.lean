/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-4543 : ℚ) / 288230376151711744, (18169 : ℚ) / 1152921504606846976⟩, ⟨(-8223 : ℚ) / 576460752303423488, (8223 : ℚ) / 576460752303423488⟩, ⟨(-1857 : ℚ) / 144115188075855872, (14857 : ℚ) / 1152921504606846976⟩], ![⟨(-1242065 : ℚ) / 288230376151711744, (4968261 : ℚ) / 1152921504606846976⟩, ⟨(-4511207 : ℚ) / 1152921504606846976, (4511205 : ℚ) / 1152921504606846976⟩, ⟨(-1019111 : ℚ) / 288230376151711744, (4076443 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state3, box3⟩

end ABCFlow.Leg4Tangent.Q1
