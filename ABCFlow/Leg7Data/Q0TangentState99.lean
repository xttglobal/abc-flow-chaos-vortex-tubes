/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-1042894693871 : ℚ) / 1152921504606846976, (1042894688175 : ℚ) / 1152921504606846976⟩, ⟨(-69022643709 : ℚ) / 576460752303423488, (138045287417 : ℚ) / 1152921504606846976⟩, ⟨(-95510517707 : ℚ) / 1152921504606846976, (47755258851 : ℚ) / 576460752303423488⟩], ![⟨(-4083358645475 : ℚ) / 576460752303423488, (8166717291301 : ℚ) / 1152921504606846976⟩, ⟨(-982295620477 : ℚ) / 1152921504606846976, (61393476279 : ℚ) / 72057594037927936⟩, ⟨(-10267062873 : ℚ) / 18014398509481984, (657092023881 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state99, box99⟩

end ABCFlow.Leg7Tangent.Q0
