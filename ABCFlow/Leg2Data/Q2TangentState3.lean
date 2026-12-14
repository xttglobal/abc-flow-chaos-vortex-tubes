/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-20875 : ℚ) / 1152921504606846976, (10437 : ℚ) / 576460752303423488⟩, ⟨(-2361 : ℚ) / 144115188075855872, (18887 : ℚ) / 1152921504606846976⟩, ⟨(-17063 : ℚ) / 1152921504606846976, (17063 : ℚ) / 1152921504606846976⟩], ![⟨(-4998009 : ℚ) / 1152921504606846976, (4998009 : ℚ) / 1152921504606846976⟩, ⟨(-1134425 : ℚ) / 288230376151711744, (4537699 : ℚ) / 1152921504606846976⟩, ⟨(-2050117 : ℚ) / 576460752303423488, (4100235 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state3, box3⟩

end ABCFlow.Leg2Tangent.Q2
