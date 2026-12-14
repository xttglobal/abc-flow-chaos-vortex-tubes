/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1696610245 : ℚ) / 1152921504606846976, (1696610175 : ℚ) / 1152921504606846976⟩, ⟨(-72106841 : ℚ) / 1152921504606846976, (72106837 : ℚ) / 1152921504606846976⟩, ⟨(-78637081 : ℚ) / 1152921504606846976, (4914817 : ℚ) / 72057594037927936⟩], ![⟨(-51073992433 : ℚ) / 1152921504606846976, (51073992419 : ℚ) / 1152921504606846976⟩, ⟨(-1969206559 : ℚ) / 1152921504606846976, (1969206557 : ℚ) / 1152921504606846976⟩, ⟨(-2182181185 : ℚ) / 1152921504606846976, (545545295 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state59, box59⟩

end ABCFlow.Leg6Tangent.Q2
