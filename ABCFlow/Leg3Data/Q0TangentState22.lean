/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-841513 : ℚ) / 1152921504606846976, (52595 : ℚ) / 72057594037927936⟩, ⟨(-682145 : ℚ) / 1152921504606846976, (341069 : ℚ) / 576460752303423488⟩, ⟨(-33559 : ℚ) / 288230376151711744, (33559 : ℚ) / 288230376151711744⟩], ![⟨(-27703923 : ℚ) / 144115188075855872, (55407847 : ℚ) / 288230376151711744⟩, ⟨(-89921809 : ℚ) / 576460752303423488, (179843625 : ℚ) / 1152921504606846976⟩, ⟨(-516275 : ℚ) / 18014398509481984, (33041601 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state22, box22⟩

end ABCFlow.Leg3Tangent.Q0
