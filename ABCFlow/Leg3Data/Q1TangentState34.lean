/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-1310459 : ℚ) / 144115188075855872, (10483707 : ℚ) / 1152921504606846976⟩, ⟨(-4980751 : ℚ) / 1152921504606846976, (4980747 : ℚ) / 1152921504606846976⟩, ⟨(-26177 : ℚ) / 18014398509481984, (1675327 : ℚ) / 1152921504606846976⟩], ![⟨(-1057675365 : ℚ) / 576460752303423488, (264418845 : ℚ) / 144115188075855872⟩, ⟨(-869259023 : ℚ) / 1152921504606846976, (108657379 : ℚ) / 144115188075855872⟩, ⟨(-97314391 : ℚ) / 576460752303423488, (48657195 : ℚ) / 288230376151711744⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state34, box34⟩

end ABCFlow.Leg3Tangent.Q1
