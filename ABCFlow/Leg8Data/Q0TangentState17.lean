/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-242847 : ℚ) / 576460752303423488, (121423 : ℚ) / 288230376151711744⟩, ⟨(-366321 : ℚ) / 1152921504606846976, (366317 : ℚ) / 1152921504606846976⟩, ⟨(-112505 : ℚ) / 1152921504606846976, (112503 : ℚ) / 1152921504606846976⟩], ![⟨(-106768461 : ℚ) / 1152921504606846976, (106768469 : ℚ) / 1152921504606846976⟩, ⟨(-40296837 : ℚ) / 576460752303423488, (80593679 : ℚ) / 1152921504606846976⟩, ⟨(-12264971 : ℚ) / 576460752303423488, (24529945 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state17, box17⟩

end ABCFlow.Leg8Tangent.Q0
