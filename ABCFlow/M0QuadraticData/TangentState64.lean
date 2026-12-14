/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State64
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-24472574825 : ℚ) / 288230376151711744, (97890297887 : ℚ) / 1152921504606846976⟩, ⟨(-62533685589 : ℚ) / 1152921504606846976, (3908355349 : ℚ) / 72057594037927936⟩, ⟨(-63488753213 : ℚ) / 1152921504606846976, (31744376607 : ℚ) / 576460752303423488⟩], ![⟨(-1569738240285 : ℚ) / 576460752303423488, (784869119569 : ℚ) / 288230376151711744⟩, ⟨(-310826117067 : ℚ) / 576460752303423488, (155413058533 : ℚ) / 288230376151711744⟩, ⟨(-623039377327 : ℚ) / 1152921504606846976, (623039377323 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨M0QuadraticTrace.state64, box64⟩

end ABCFlow.M0QuadraticTangentTrace
