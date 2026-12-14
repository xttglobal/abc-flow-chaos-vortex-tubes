/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1771907 : ℚ) / 576460752303423488, (3543817 : ℚ) / 1152921504606846976⟩, ⟨(-1255507 : ℚ) / 576460752303423488, (1255499 : ℚ) / 576460752303423488⟩, ⟨(-145795 : ℚ) / 288230376151711744, (145795 : ℚ) / 288230376151711744⟩], ![⟨(-784910725 : ℚ) / 1152921504606846976, (784910731 : ℚ) / 1152921504606846976⟩, ⟨(-267597519 : ℚ) / 576460752303423488, (16724845 : ℚ) / 36028797018963968⟩, ⟨(-3035507 : ℚ) / 36028797018963968, (97136225 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state29, box29⟩

end ABCFlow.Leg2Tangent.Q0
