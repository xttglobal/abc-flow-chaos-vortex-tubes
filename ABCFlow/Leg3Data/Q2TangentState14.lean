/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-264757 : ℚ) / 1152921504606846976, (66189 : ℚ) / 288230376151711744⟩, ⟨(-92275 : ℚ) / 576460752303423488, (184549 : ℚ) / 1152921504606846976⟩, ⟨(-93359 : ℚ) / 1152921504606846976, (93357 : ℚ) / 1152921504606846976⟩], ![⟨(-8976603 : ℚ) / 144115188075855872, (17953207 : ℚ) / 288230376151711744⟩, ⟨(-50190181 : ℚ) / 1152921504606846976, (25095089 : ℚ) / 576460752303423488⟩, ⟨(-1590121 : ℚ) / 72057594037927936, (12720969 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state14, box14⟩

end ABCFlow.Leg3Tangent.Q2
