/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-234922469619 : ℚ) / 1152921504606846976, (234922471299 : ℚ) / 1152921504606846976⟩, ⟨(-27684897349 : ℚ) / 1152921504606846976, (13842448791 : ℚ) / 576460752303423488⟩, ⟨(-823416641 : ℚ) / 1152921504606846976, (823416641 : ℚ) / 1152921504606846976⟩], ![⟨(-3819027082507 : ℚ) / 1152921504606846976, (954756770209 : ℚ) / 288230376151711744⟩, ⟨(-217845685869 : ℚ) / 576460752303423488, (6807677681 : ℚ) / 18014398509481984⟩, ⟨(-455566331 : ℚ) / 72057594037927936, (7289061295 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state112, box112⟩

end ABCFlow.Leg6Tangent.Q1
