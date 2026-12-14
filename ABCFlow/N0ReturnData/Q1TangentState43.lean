/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-46339949 : ℚ) / 576460752303423488, (46339993 : ℚ) / 576460752303423488⟩, ⟨(-2608939 : ℚ) / 144115188075855872, (20871521 : ℚ) / 1152921504606846976⟩, ⟨(-14117069 : ℚ) / 1152921504606846976, (14117069 : ℚ) / 1152921504606846976⟩], ![⟨(-684186195 : ℚ) / 72057594037927936, (10946979237 : ℚ) / 1152921504606846976⟩, ⟨(-641545401 : ℚ) / 576460752303423488, (641545405 : ℚ) / 576460752303423488⟩, ⟨(-127244059 : ℚ) / 288230376151711744, (508976237 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state43, box43⟩

end ABCFlow.N0ReturnTangent.Q1
