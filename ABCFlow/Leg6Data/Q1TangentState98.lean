/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-9247592507 : ℚ) / 576460752303423488, (9247592543 : ℚ) / 576460752303423488⟩, ⟨(-1236654505 : ℚ) / 72057594037927936, (19786472253 : ℚ) / 1152921504606846976⟩, ⟨(-34063589 : ℚ) / 144115188075855872, (272508711 : ℚ) / 1152921504606846976⟩], ![⟨(-79261646957 : ℚ) / 288230376151711744, (317046587635 : ℚ) / 1152921504606846976⟩, ⟨(-316211847067 : ℚ) / 1152921504606846976, (39526480869 : ℚ) / 144115188075855872⟩, ⟨(-2135388575 : ℚ) / 576460752303423488, (2135388575 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state98, box98⟩

end ABCFlow.Leg6Tangent.Q1
