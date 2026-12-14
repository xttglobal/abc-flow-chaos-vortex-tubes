/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State26
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-3368051 : ℚ) / 144115188075855872, (26944403 : ℚ) / 1152921504606846976⟩, ⟨(-10520131 : ℚ) / 576460752303423488, (5260063 : ℚ) / 288230376151711744⟩, ⟨(-4279765 : ℚ) / 1152921504606846976, (1069941 : ℚ) / 288230376151711744⟩], ![⟨(-1713850145 : ℚ) / 288230376151711744, (6855400561 : ℚ) / 1152921504606846976⟩, ⟨(-2653219157 : ℚ) / 576460752303423488, (2653219155 : ℚ) / 576460752303423488⟩, ⟨(-467536025 : ℚ) / 576460752303423488, (935072049 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨M0QuadraticTrace.state26, box26⟩

end ABCFlow.M0QuadraticTangentTrace
