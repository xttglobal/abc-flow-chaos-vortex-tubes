/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-215939665487 : ℚ) / 576460752303423488, (431879330031 : ℚ) / 1152921504606846976⟩, ⟨(-16551042289 : ℚ) / 36028797018963968, (529633353249 : ℚ) / 1152921504606846976⟩, ⟨(-51949923057 : ℚ) / 144115188075855872, (415599384491 : ℚ) / 1152921504606846976⟩], ![⟨(-3230301583543 : ℚ) / 1152921504606846976, (3230301583063 : ℚ) / 1152921504606846976⟩, ⟨(-1789783907119 : ℚ) / 576460752303423488, (1789783907127 : ℚ) / 576460752303423488⟩, ⟨(-1361820711725 : ℚ) / 576460752303423488, (2723641423389 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state114, box114⟩

end ABCFlow.Leg4Tangent.Q0
