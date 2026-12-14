/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-115390382179 : ℚ) / 288230376151711744, (28847595727 : ℚ) / 72057594037927936⟩, ⟨(-111676434061 : ℚ) / 1152921504606846976, (111676434065 : ℚ) / 1152921504606846976⟩, ⟨(-8534120253 : ℚ) / 144115188075855872, (68272962023 : ℚ) / 1152921504606846976⟩], ![⟨(-3667617342131 : ℚ) / 1152921504606846976, (458452168153 : ℚ) / 144115188075855872⟩, ⟨(-852113072495 : ℚ) / 1152921504606846976, (106514134059 : ℚ) / 144115188075855872⟩, ⟨(-520235554465 : ℚ) / 1152921504606846976, (130058888621 : ℚ) / 288230376151711744⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state89, box89⟩

end ABCFlow.Leg7Tangent.Q2
