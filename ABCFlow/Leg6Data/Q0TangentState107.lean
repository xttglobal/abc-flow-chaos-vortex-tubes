/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-97722131507 : ℚ) / 1152921504606846976, (24430533063 : ℚ) / 288230376151711744⟩, ⟨(-35521687215 : ℚ) / 1152921504606846976, (35521687589 : ℚ) / 1152921504606846976⟩, ⟨(-310067689 : ℚ) / 1152921504606846976, (38758461 : ℚ) / 144115188075855872⟩], ![⟨(-1595661823417 : ℚ) / 1152921504606846976, (199457727911 : ℚ) / 144115188075855872⟩, ⟨(-565968486261 : ℚ) / 1152921504606846976, (565968486257 : ℚ) / 1152921504606846976⟩, ⟨(-3874099091 : ℚ) / 1152921504606846976, (1937049545 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state107, box107⟩

end ABCFlow.Leg6Tangent.Q0
