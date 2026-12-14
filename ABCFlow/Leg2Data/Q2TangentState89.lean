/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-164125103653 : ℚ) / 576460752303423488, (164125104631 : ℚ) / 576460752303423488⟩, ⟨(-8568558855 : ℚ) / 144115188075855872, (68548470827 : ℚ) / 1152921504606846976⟩, ⟨(-20667923585 : ℚ) / 576460752303423488, (41335847179 : ℚ) / 1152921504606846976⟩], ![⟨(-2879717746901 : ℚ) / 1152921504606846976, (719929436699 : ℚ) / 288230376151711744⟩, ⟨(-143541302785 : ℚ) / 288230376151711744, (287082605575 : ℚ) / 576460752303423488⟩, ⟨(-345513803679 : ℚ) / 1152921504606846976, (172756901837 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state89, box89⟩

end ABCFlow.Leg2Tangent.Q2
