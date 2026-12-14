/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-551604469173 : ℚ) / 1152921504606846976, (137901116329 : ℚ) / 288230376151711744⟩, ⟨(-15818723195 : ℚ) / 288230376151711744, (63274892773 : ℚ) / 1152921504606846976⟩, ⟨(-46854793287 : ℚ) / 1152921504606846976, (46854793289 : ℚ) / 1152921504606846976⟩], ![⟨(-5145505894447 : ℚ) / 1152921504606846976, (5145505894865 : ℚ) / 1152921504606846976⟩, ⟨(-276979833225 : ℚ) / 576460752303423488, (138489916611 : ℚ) / 288230376151711744⟩, ⟨(-404637198149 : ℚ) / 1152921504606846976, (202318599075 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state95, box95⟩

end ABCFlow.Leg3Tangent.Q2
