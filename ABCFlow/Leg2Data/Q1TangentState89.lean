/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-81721035903 : ℚ) / 288230376151711744, (163442071191 : ℚ) / 576460752303423488⟩, ⟨(-68176646379 : ℚ) / 1152921504606846976, (34088323185 : ℚ) / 576460752303423488⟩, ⟨(-10277943721 : ℚ) / 288230376151711744, (20555887443 : ℚ) / 576460752303423488⟩], ![⟨(-1432375914471 : ℚ) / 576460752303423488, (179046989255 : ℚ) / 72057594037927936⟩, ⟨(-570338553977 : ℚ) / 1152921504606846976, (570338553963 : ℚ) / 1152921504606846976⟩, ⟨(-42901022729 : ℚ) / 144115188075855872, (85802045459 : ℚ) / 288230376151711744⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state89, box89⟩

end ABCFlow.Leg2Tangent.Q1
