/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-88705551 : ℚ) / 144115188075855872, (44352847 : ℚ) / 72057594037927936⟩, ⟨(-46777031 : ℚ) / 288230376151711744, (187108135 : ℚ) / 1152921504606846976⟩, ⟨(-41671639 : ℚ) / 288230376151711744, (41671639 : ℚ) / 288230376151711744⟩], ![⟨(-58899410599 : ℚ) / 1152921504606846976, (58899409135 : ℚ) / 1152921504606846976⟩, ⟨(-3208698433 : ℚ) / 1152921504606846976, (1604349211 : ℚ) / 576460752303423488⟩, ⟨(-1169249995 : ℚ) / 576460752303423488, (2338499991 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state53, box53⟩

end ABCFlow.Leg4Tangent.Q1
