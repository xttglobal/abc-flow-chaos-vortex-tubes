/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1006429 : ℚ) / 1152921504606846976, (1006425 : ℚ) / 1152921504606846976⟩, ⟨(-406157 : ℚ) / 576460752303423488, (812303 : ℚ) / 1152921504606846976⟩, ⟨(-155653 : ℚ) / 1152921504606846976, (155653 : ℚ) / 1152921504606846976⟩], ![⟨(-131667049 : ℚ) / 576460752303423488, (263334107 : ℚ) / 1152921504606846976⟩, ⟨(-106305911 : ℚ) / 576460752303423488, (106305909 : ℚ) / 576460752303423488⟩, ⟨(-37682157 : ℚ) / 1152921504606846976, (18841079 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state23, box23⟩

end ABCFlow.Leg3Tangent.Q2
