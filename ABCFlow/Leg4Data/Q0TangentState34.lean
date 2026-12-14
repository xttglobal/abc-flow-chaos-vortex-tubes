/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-4925471 : ℚ) / 576460752303423488, (9850911 : ℚ) / 1152921504606846976⟩, ⟨(-4670933 : ℚ) / 1152921504606846976, (4670911 : ℚ) / 1152921504606846976⟩, ⟨(-1571159 : ℚ) / 1152921504606846976, (785579 : ℚ) / 576460752303423488⟩], ![⟨(-2109721321 : ℚ) / 1152921504606846976, (527430327 : ℚ) / 288230376151711744⟩, ⟨(-27042991 : ℚ) / 36028797018963968, (865375701 : ℚ) / 1152921504606846976⟩, ⟨(-193636417 : ℚ) / 1152921504606846976, (193636417 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state34, box34⟩

end ABCFlow.Leg4Tangent.Q0
