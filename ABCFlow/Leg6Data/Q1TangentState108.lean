/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-118363184009 : ℚ) / 1152921504606846976, (59181592425 : ℚ) / 576460752303423488⟩, ⟨(-2136638805 : ℚ) / 72057594037927936, (17093110587 : ℚ) / 576460752303423488⟩, ⟨(-351874355 : ℚ) / 1152921504606846976, (351874355 : ℚ) / 1152921504606846976⟩], ![⟨(-1930574322979 : ℚ) / 1152921504606846976, (1930574322125 : ℚ) / 1152921504606846976⟩, ⟨(-544228293833 : ℚ) / 1152921504606846976, (544228293637 : ℚ) / 1152921504606846976⟩, ⟨(-4171071725 : ℚ) / 1152921504606846976, (1042767931 : ℚ) / 288230376151711744⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state108, box108⟩

end ABCFlow.Leg6Tangent.Q1
