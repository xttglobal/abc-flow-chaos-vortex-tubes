/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-33330935 : ℚ) / 1152921504606846976, (16665489 : ℚ) / 576460752303423488⟩, ⟨(-9846089 : ℚ) / 1152921504606846976, (9846097 : ℚ) / 1152921504606846976⟩, ⟨(-2487889 : ℚ) / 576460752303423488, (155493 : ℚ) / 36028797018963968⟩], ![⟨(-5452659877 : ℚ) / 1152921504606846976, (2726329889 : ℚ) / 576460752303423488⟩, ⟨(-1119614473 : ℚ) / 1152921504606846976, (1119614447 : ℚ) / 1152921504606846976⟩, ⟨(-168751711 : ℚ) / 576460752303423488, (337503421 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state39, box39⟩

end ABCFlow.Leg3Tangent.Q3
