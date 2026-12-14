/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State139
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box139 : Fin 2 → JetChecker.Box := ![![⟨(-527273309239 : ℚ) / 1152921504606846976, (65909163931 : ℚ) / 144115188075855872⟩, ⟨(-144859866491 : ℚ) / 1152921504606846976, (144859866667 : ℚ) / 1152921504606846976⟩, ⟨(-93392182423 : ℚ) / 576460752303423488, (93392182419 : ℚ) / 576460752303423488⟩], ![⟨(-6105919838855 : ℚ) / 1152921504606846976, (1526479960047 : ℚ) / 288230376151711744⟩, ⟨(-1049872206891 : ℚ) / 1152921504606846976, (1049872206989 : ℚ) / 1152921504606846976⟩, ⟨(-146870653555 : ℚ) / 144115188075855872, (1174965228439 : ℚ) / 1152921504606846976⟩]]

def state139 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state139, box139⟩

end ABCFlow.Leg6Tangent.Q2
