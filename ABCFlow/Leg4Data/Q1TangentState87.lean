/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-235257541117 : ℚ) / 1152921504606846976, (235257543219 : ℚ) / 1152921504606846976⟩, ⟨(-38247649131 : ℚ) / 576460752303423488, (38247649133 : ℚ) / 576460752303423488⟩, ⟨(-31063429269 : ℚ) / 576460752303423488, (7765857317 : ℚ) / 144115188075855872⟩], ![⟨(-2019997851873 : ℚ) / 1152921504606846976, (2019997849217 : ℚ) / 1152921504606846976⟩, ⟨(-624100514381 : ℚ) / 1152921504606846976, (78012564297 : ℚ) / 144115188075855872⟩, ⟨(-126608124399 : ℚ) / 288230376151711744, (253216248801 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state87, box87⟩

end ABCFlow.Leg4Tangent.Q1
