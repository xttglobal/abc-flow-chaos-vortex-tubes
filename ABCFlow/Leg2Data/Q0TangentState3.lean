/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-20877 : ℚ) / 1152921504606846976, (20879 : ℚ) / 1152921504606846976⟩, ⟨(-18889 : ℚ) / 1152921504606846976, (2361 : ℚ) / 144115188075855872⟩, ⟨(-17063 : ℚ) / 1152921504606846976, (17061 : ℚ) / 1152921504606846976⟩], ![⟨(-4998491 : ℚ) / 1152921504606846976, (1249623 : ℚ) / 288230376151711744⟩, ⟨(-4537717 : ℚ) / 1152921504606846976, (2268859 : ℚ) / 576460752303423488⟩, ⟨(-1025039 : ℚ) / 288230376151711744, (4100157 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state3, box3⟩

end ABCFlow.Leg2Tangent.Q0
