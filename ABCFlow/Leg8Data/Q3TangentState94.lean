/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-183549267627 : ℚ) / 288230376151711744, (734197071281 : ℚ) / 1152921504606846976⟩, ⟨(-45159059039 : ℚ) / 576460752303423488, (22579529521 : ℚ) / 288230376151711744⟩, ⟨(-62426205531 : ℚ) / 1152921504606846976, (31213102763 : ℚ) / 576460752303423488⟩], ![⟨(-5520540905087 : ℚ) / 1152921504606846976, (1380135226589 : ℚ) / 288230376151711744⟩, ⟨(-322295970973 : ℚ) / 576460752303423488, (644591941941 : ℚ) / 1152921504606846976⟩, ⟨(-440993001343 : ℚ) / 1152921504606846976, (440993001349 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state94, box94⟩

end ABCFlow.Leg8Tangent.Q3
