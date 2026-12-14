/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-999259187 : ℚ) / 144115188075855872, (1998517879 : ℚ) / 288230376151711744⟩, ⟨(-4709935135 : ℚ) / 1152921504606846976, (4709935127 : ℚ) / 1152921504606846976⟩, ⟨(-5506624633 : ℚ) / 1152921504606846976, (5506624637 : ℚ) / 1152921504606846976⟩], ![⟨(-225164870733 : ℚ) / 1152921504606846976, (225164869823 : ℚ) / 1152921504606846976⟩, ⟨(-21977251477 : ℚ) / 576460752303423488, (43954502951 : ℚ) / 1152921504606846976⟩, ⟨(-50705437901 : ℚ) / 1152921504606846976, (25352718947 : ℚ) / 576460752303423488⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state63, box63⟩

end ABCFlow.Leg4Tangent.Q0
