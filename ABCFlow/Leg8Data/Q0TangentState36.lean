/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-2607977 : ℚ) / 144115188075855872, (10431899 : ℚ) / 576460752303423488⟩, ⟨(-8186849 : ℚ) / 1152921504606846976, (8186841 : ℚ) / 1152921504606846976⟩, ⟨(-3242849 : ℚ) / 1152921504606846976, (3242851 : ℚ) / 1152921504606846976⟩], ![⟨(-3159069123 : ℚ) / 1152921504606846976, (3159069235 : ℚ) / 1152921504606846976⟩, ⟨(-31291711 : ℚ) / 36028797018963968, (125166847 : ℚ) / 144115188075855872⟩, ⟨(-251959587 : ℚ) / 1152921504606846976, (251959587 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state36, box36⟩

end ABCFlow.Leg8Tangent.Q0
