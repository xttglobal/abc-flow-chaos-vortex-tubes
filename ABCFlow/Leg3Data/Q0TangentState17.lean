/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-393953 : ℚ) / 1152921504606846976, (196979 : ℚ) / 576460752303423488⟩, ⟨(-297729 : ℚ) / 1152921504606846976, (148863 : ℚ) / 576460752303423488⟩, ⟨(-91397 : ℚ) / 1152921504606846976, (91397 : ℚ) / 1152921504606846976⟩], ![⟨(-106459987 : ℚ) / 1152921504606846976, (106459989 : ℚ) / 1152921504606846976⟩, ⟨(-80518737 : ℚ) / 1152921504606846976, (40259371 : ℚ) / 576460752303423488⟩, ⟨(-24481621 : ℚ) / 1152921504606846976, (3060203 : ℚ) / 144115188075855872⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state17, box17⟩

end ABCFlow.Leg3Tangent.Q0
