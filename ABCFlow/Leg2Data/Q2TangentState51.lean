/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-513905703 : ℚ) / 1152921504606846976, (513906323 : ℚ) / 1152921504606846976⟩, ⟨(-124952297 : ℚ) / 1152921504606846976, (7809519 : ℚ) / 72057594037927936⟩, ⟨(-109069637 : ℚ) / 1152921504606846976, (54534819 : ℚ) / 576460752303423488⟩], ![⟨(-10580944899 : ℚ) / 288230376151711744, (42323779567 : ℚ) / 1152921504606846976⟩, ⟨(-1248900239 : ℚ) / 576460752303423488, (624450119 : ℚ) / 288230376151711744⟩, ⟨(-827314495 : ℚ) / 576460752303423488, (1654628989 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state51, box51⟩

end ABCFlow.Leg2Tangent.Q2
