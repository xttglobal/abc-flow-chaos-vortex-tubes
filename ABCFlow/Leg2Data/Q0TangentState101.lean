/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-555393677769 : ℚ) / 1152921504606846976, (555393676787 : ℚ) / 1152921504606846976⟩, ⟨(-33406527627 : ℚ) / 288230376151711744, (133626110499 : ℚ) / 1152921504606846976⟩, ⟨(-1961685505 : ℚ) / 36028797018963968, (62773936163 : ℚ) / 1152921504606846976⟩], ![⟨(-2379341820059 : ℚ) / 576460752303423488, (2379341820411 : ℚ) / 576460752303423488⟩, ⟨(-998856903785 : ℚ) / 1152921504606846976, (998856903761 : ℚ) / 1152921504606846976⟩, ⟨(-443995943291 : ℚ) / 1152921504606846976, (443995943299 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state101, box101⟩

end ABCFlow.Leg2Tangent.Q0
