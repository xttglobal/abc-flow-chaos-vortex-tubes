/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-1657953567 : ℚ) / 144115188075855872, (6631814475 : ℚ) / 576460752303423488⟩, ⟨(-3775954101 : ℚ) / 288230376151711744, (15103816413 : ℚ) / 1152921504606846976⟩, ⟨(-3433834019 : ℚ) / 288230376151711744, (13735336075 : ℚ) / 1152921504606846976⟩], ![⟨(-24659312269 : ℚ) / 144115188075855872, (197274496789 : ℚ) / 1152921504606846976⟩, ⟨(-7503333503 : ℚ) / 72057594037927936, (120053336035 : ℚ) / 1152921504606846976⟩, ⟨(-54275975497 : ℚ) / 576460752303423488, (108551950993 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state67, box67⟩

end ABCFlow.N0ReturnTangent.Q3
