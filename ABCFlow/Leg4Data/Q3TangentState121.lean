/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-270402194003 : ℚ) / 144115188075855872, (2163217550355 : ℚ) / 1152921504606846976⟩, ⟨(-133379470967 : ℚ) / 144115188075855872, (266758941935 : ℚ) / 288230376151711744⟩, ⟨(-387162309783 : ℚ) / 1152921504606846976, (387162309783 : ℚ) / 1152921504606846976⟩], ![⟨(-927753386671 : ℚ) / 72057594037927936, (1855506773475 : ℚ) / 144115188075855872⟩, ⟨(-7143763784541 : ℚ) / 1152921504606846976, (1785940946135 : ℚ) / 288230376151711744⟩, ⟨(-1273962696593 : ℚ) / 576460752303423488, (636981348295 : ℚ) / 288230376151711744⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state121, box121⟩

end ABCFlow.Leg4Tangent.Q3
