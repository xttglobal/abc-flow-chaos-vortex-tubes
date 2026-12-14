/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-20084410103 : ℚ) / 72057594037927936, (40168820225 : ℚ) / 144115188075855872⟩, ⟨(-88607303943 : ℚ) / 1152921504606846976, (88607303941 : ℚ) / 1152921504606846976⟩, ⟨(-29745843115 : ℚ) / 576460752303423488, (59491686235 : ℚ) / 1152921504606846976⟩], ![⟨(-2424094325099 : ℚ) / 1152921504606846976, (2424094326111 : ℚ) / 1152921504606846976⟩, ⟨(-319981281383 : ℚ) / 576460752303423488, (159990640687 : ℚ) / 288230376151711744⟩, ⟨(-429250526339 : ℚ) / 1152921504606846976, (429250526351 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state87, box87⟩

end ABCFlow.Leg8Tangent.Q1
