/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-814730371399 : ℚ) / 1152921504606846976, (101841296265 : ℚ) / 144115188075855872⟩, ⟨(-94774503107 : ℚ) / 1152921504606846976, (11846812889 : ℚ) / 144115188075855872⟩, ⟨(-2209304489 : ℚ) / 36028797018963968, (70697743643 : ℚ) / 1152921504606846976⟩], ![⟨(-1521911460507 : ℚ) / 288230376151711744, (6087645848979 : ℚ) / 1152921504606846976⟩, ⟨(-330085867223 : ℚ) / 576460752303423488, (41260733403 : ℚ) / 72057594037927936⟩, ⟨(-483828278555 : ℚ) / 1152921504606846976, (483828278559 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state96, box96⟩

end ABCFlow.Leg8Tangent.Q0
