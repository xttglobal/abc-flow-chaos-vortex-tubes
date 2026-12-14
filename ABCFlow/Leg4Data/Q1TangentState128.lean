/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5723050190427 : ℚ) / 1152921504606846976, (1430762548415 : ℚ) / 288230376151711744⟩, ⟨(-771966271471 : ℚ) / 1152921504606846976, (771966271489 : ℚ) / 1152921504606846976⟩, ⟨(-109806593237 : ℚ) / 576460752303423488, (219613186481 : ℚ) / 1152921504606846976⟩], ![⟨(-9726670891783 : ℚ) / 288230376151711744, (2431667722683 : ℚ) / 72057594037927936⟩, ⟨(-641379309123 : ℚ) / 144115188075855872, (5131034472985 : ℚ) / 1152921504606846976⟩, ⟨(-1434076727325 : ℚ) / 1152921504606846976, (1434076727329 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state128, box128⟩

end ABCFlow.Leg4Tangent.Q1
