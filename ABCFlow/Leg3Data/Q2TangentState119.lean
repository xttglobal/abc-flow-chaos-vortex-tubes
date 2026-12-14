/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-94298434247 : ℚ) / 72057594037927936, (377193736741 : ℚ) / 288230376151711744⟩, ⟨(-819843801279 : ℚ) / 1152921504606846976, (409921900637 : ℚ) / 576460752303423488⟩, ⟨(-74461318989 : ℚ) / 288230376151711744, (37230659495 : ℚ) / 144115188075855872⟩], ![⟨(-5702788242971 : ℚ) / 576460752303423488, (11405576486065 : ℚ) / 1152921504606846976⟩, ⟨(-3025408729311 : ℚ) / 576460752303423488, (6050817458615 : ℚ) / 1152921504606846976⟩, ⟨(-1080894563047 : ℚ) / 576460752303423488, (2161789126093 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state119, box119⟩

end ABCFlow.Leg3Tangent.Q2
