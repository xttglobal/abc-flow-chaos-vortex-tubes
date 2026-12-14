/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-1791516051 : ℚ) / 144115188075855872, (895758025 : ℚ) / 72057594037927936⟩, ⟨(-5612427747 : ℚ) / 288230376151711744, (22449710989 : ℚ) / 1152921504606846976⟩, ⟨(-18287867849 : ℚ) / 1152921504606846976, (4571966963 : ℚ) / 288230376151711744⟩], ![⟨(-46466027015 : ℚ) / 288230376151711744, (46466026813 : ℚ) / 288230376151711744⟩, ⟨(-190970211835 : ℚ) / 1152921504606846976, (190970211833 : ℚ) / 1152921504606846976⟩, ⟨(-38634248789 : ℚ) / 288230376151711744, (77268497577 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state70, box70⟩

end ABCFlow.Leg2Tangent.Q3
