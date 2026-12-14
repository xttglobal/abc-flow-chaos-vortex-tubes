/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-502028445359 : ℚ) / 1152921504606846976, (125507111339 : ℚ) / 288230376151711744⟩, ⟨(-143566338697 : ℚ) / 288230376151711744, (574265354801 : ℚ) / 1152921504606846976⟩, ⟨(-365309696845 : ℚ) / 1152921504606846976, (365309696861 : ℚ) / 1152921504606846976⟩], ![⟨(-1869796548439 : ℚ) / 576460752303423488, (1869796548117 : ℚ) / 576460752303423488⟩, ⟨(-2004003881399 : ℚ) / 576460752303423488, (1002001940697 : ℚ) / 288230376151711744⟩, ⟨(-2492354944763 : ℚ) / 1152921504606846976, (1246177472367 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state114, box114⟩

end ABCFlow.Leg2Tangent.Q3
