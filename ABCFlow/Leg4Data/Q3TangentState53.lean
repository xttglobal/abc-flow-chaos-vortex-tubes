/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-355141911 : ℚ) / 576460752303423488, (355141313 : ℚ) / 576460752303423488⟩, ⟨(-93585829 : ℚ) / 576460752303423488, (187171639 : ℚ) / 1152921504606846976⟩, ⟨(-2606201 : ℚ) / 18014398509481984, (83398433 : ℚ) / 576460752303423488⟩], ![⟨(-7370513167 : ℚ) / 144115188075855872, (7370513265 : ℚ) / 144115188075855872⟩, ⟨(-3217592167 : ℚ) / 1152921504606846976, (1608796085 : ℚ) / 576460752303423488⟩, ⟨(-586309595 : ℚ) / 288230376151711744, (2345238379 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state53, box53⟩

end ABCFlow.Leg4Tangent.Q3
