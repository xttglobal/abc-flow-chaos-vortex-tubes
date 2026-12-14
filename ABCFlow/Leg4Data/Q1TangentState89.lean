/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-77623673883 : ℚ) / 288230376151711744, (4851479659 : ℚ) / 18014398509481984⟩, ⟨(-40105866475 : ℚ) / 576460752303423488, (80211732955 : ℚ) / 1152921504606846976⟩, ⟨(-13574078945 : ℚ) / 288230376151711744, (54296315779 : ℚ) / 1152921504606846976⟩], ![⟨(-166218912403 : ℚ) / 72057594037927936, (2659502595107 : ℚ) / 1152921504606846976⟩, ⟨(-654018739863 : ℚ) / 1152921504606846976, (654018739857 : ℚ) / 1152921504606846976⟩, ⟨(-442273029693 : ℚ) / 1152921504606846976, (221136514849 : ℚ) / 576460752303423488⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state89, box89⟩

end ABCFlow.Leg4Tangent.Q1
