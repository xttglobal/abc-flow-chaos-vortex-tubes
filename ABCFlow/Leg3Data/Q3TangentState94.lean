/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-516196355643 : ℚ) / 1152921504606846976, (516196357081 : ℚ) / 1152921504606846976⟩, ⟨(-63465412293 : ℚ) / 1152921504606846976, (3966588269 : ℚ) / 72057594037927936⟩, ⟨(-21844518531 : ℚ) / 576460752303423488, (21844518525 : ℚ) / 576460752303423488⟩], ![⟨(-2412962037579 : ℚ) / 576460752303423488, (4825924071459 : ℚ) / 1152921504606846976⟩, ⟨(-560542096739 : ℚ) / 1152921504606846976, (140135524189 : ℚ) / 288230376151711744⟩, ⟨(-381947939921 : ℚ) / 1152921504606846976, (381947939901 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state94, box94⟩

end ABCFlow.Leg3Tangent.Q3
