/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-3774104590589 : ℚ) / 576460752303423488, (7548209176577 : ℚ) / 1152921504606846976⟩, ⟨(-1116469300929 : ℚ) / 1152921504606846976, (139558662613 : ℚ) / 144115188075855872⟩, ⟨(-22211572897 : ℚ) / 72057594037927936, (177692583171 : ℚ) / 576460752303423488⟩], ![⟨(-48148668022775 : ℚ) / 1152921504606846976, (48148668023183 : ℚ) / 1152921504606846976⟩, ⟨(-1746470602055 : ℚ) / 288230376151711744, (6985882408237 : ℚ) / 1152921504606846976⟩, ⟨(-2189599712043 : ℚ) / 1152921504606846976, (1094799856027 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state127, box127⟩

end ABCFlow.Leg7Tangent.Q1
