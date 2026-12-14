/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-1338778811 : ℚ) / 576460752303423488, (1338778753 : ℚ) / 576460752303423488⟩, ⟨(-151386147 : ℚ) / 1152921504606846976, (37846537 : ℚ) / 288230376151711744⟩, ⟨(-128540965 : ℚ) / 1152921504606846976, (4016905 : ℚ) / 36028797018963968⟩], ![⟨(-79383366227 : ℚ) / 1152921504606846976, (79383366085 : ℚ) / 1152921504606846976⟩, ⟨(-406215857 : ℚ) / 144115188075855872, (1624863425 : ℚ) / 576460752303423488⟩, ⟨(-2760672099 : ℚ) / 1152921504606846976, (2760672095 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state63, box63⟩

end ABCFlow.Leg6Tangent.Q0
