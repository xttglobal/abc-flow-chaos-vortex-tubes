/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-162198613425 : ℚ) / 1152921504606846976, (40549653265 : ℚ) / 288230376151711744⟩, ⟨(-60994872855 : ℚ) / 1152921504606846976, (60994872843 : ℚ) / 1152921504606846976⟩, ⟨(-6911754999 : ℚ) / 144115188075855872, (27647020001 : ℚ) / 576460752303423488⟩], ![⟨(-22324532775 : ℚ) / 18014398509481984, (1428770097851 : ℚ) / 1152921504606846976⟩, ⟨(-31927719155 : ℚ) / 72057594037927936, (127710876615 : ℚ) / 288230376151711744⟩, ⟨(-462581167729 : ℚ) / 1152921504606846976, (462581167745 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state84, box84⟩

end ABCFlow.Leg2Tangent.Q0
