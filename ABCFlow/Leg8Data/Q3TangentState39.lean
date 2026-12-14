/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-1292459 : ℚ) / 36028797018963968, (41358709 : ℚ) / 1152921504606846976⟩, ⟨(-6198481 : ℚ) / 576460752303423488, (774811 : ℚ) / 72057594037927936⟩, ⟨(-6251349 : ℚ) / 1152921504606846976, (6251349 : ℚ) / 1152921504606846976⟩], ![⟨(-2749996321 : ℚ) / 576460752303423488, (5499992677 : ℚ) / 1152921504606846976⟩, ⟨(-1151404217 : ℚ) / 1152921504606846976, (1151404225 : ℚ) / 1152921504606846976⟩, ⟨(-348759437 : ℚ) / 1152921504606846976, (348759437 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state39, box39⟩

end ABCFlow.Leg8Tangent.Q3
