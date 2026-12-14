/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State162
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box162 : Fin 2 → JetChecker.Box := ![![⟨(-1795141931019 : ℚ) / 576460752303423488, (3590283869841 : ℚ) / 1152921504606846976⟩, ⟨(-595610453755 : ℚ) / 1152921504606846976, (595610453819 : ℚ) / 1152921504606846976⟩, ⟨(-297602612227 : ℚ) / 1152921504606846976, (37200326529 : ℚ) / 144115188075855872⟩], ![⟨(-17982816022515 : ℚ) / 576460752303423488, (8991408009237 : ℚ) / 288230376151711744⟩, ⟨(-1657501452153 : ℚ) / 576460752303423488, (3315002904269 : ℚ) / 1152921504606846976⟩, ⟨(-1516636961825 : ℚ) / 1152921504606846976, (758318480911 : ℚ) / 576460752303423488⟩]]

def state162 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state162, box162⟩

end ABCFlow.Leg6Tangent.Q1
