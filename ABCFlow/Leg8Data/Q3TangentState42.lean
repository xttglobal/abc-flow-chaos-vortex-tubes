/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-79970197 : ℚ) / 1152921504606846976, (79970231 : ℚ) / 1152921504606846976⟩, ⟨(-4822215 : ℚ) / 288230376151711744, (19288873 : ℚ) / 1152921504606846976⟩, ⟨(-12136529 : ℚ) / 1152921504606846976, (6068265 : ℚ) / 576460752303423488⟩], ![⟨(-2322609145 : ℚ) / 288230376151711744, (9290436635 : ℚ) / 1152921504606846976⟩, ⟨(-638519915 : ℚ) / 576460752303423488, (638519919 : ℚ) / 576460752303423488⟩, ⟨(-118001785 : ℚ) / 288230376151711744, (118001785 : ℚ) / 288230376151711744⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state42, box42⟩

end ABCFlow.Leg8Tangent.Q3
