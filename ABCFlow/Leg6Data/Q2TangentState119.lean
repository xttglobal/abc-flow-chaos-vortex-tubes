/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-158441274671 : ℚ) / 288230376151711744, (633765104869 : ℚ) / 1152921504606846976⟩, ⟨(-25977319809 : ℚ) / 1152921504606846976, (6494330007 : ℚ) / 288230376151711744⟩, ⟨(-1869133849 : ℚ) / 288230376151711744, (3738267699 : ℚ) / 576460752303423488⟩], ![⟨(-5098120747983 : ℚ) / 576460752303423488, (10196241499655 : ℚ) / 1152921504606846976⟩, ⟨(-168098997357 : ℚ) / 576460752303423488, (21012374677 : ℚ) / 72057594037927936⟩, ⟨(-12685639675 : ℚ) / 288230376151711744, (12685639675 : ℚ) / 288230376151711744⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state119, box119⟩

end ABCFlow.Leg6Tangent.Q2
