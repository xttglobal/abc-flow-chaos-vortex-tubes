/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-66494217 : ℚ) / 1152921504606846976, (66494231 : ℚ) / 1152921504606846976⟩, ⟨(-27971181 : ℚ) / 576460752303423488, (3496399 : ℚ) / 72057594037927936⟩, ⟨(-35715025 : ℚ) / 1152921504606846976, (17857511 : ℚ) / 576460752303423488⟩], ![⟨(-450383491 : ℚ) / 288230376151711744, (1801533965 : ℚ) / 1152921504606846976⟩, ⟨(-1609920117 : ℚ) / 1152921504606846976, (804960059 : ℚ) / 576460752303423488⟩, ⟨(-543876575 : ℚ) / 576460752303423488, (16996143 : ℚ) / 18014398509481984⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state36, box36⟩

end ABCFlow.Leg6Tangent.Q3
