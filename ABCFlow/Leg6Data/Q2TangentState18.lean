/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-1029625 : ℚ) / 1152921504606846976, (514813 : ℚ) / 576460752303423488⟩, ⟨(-1297599 : ℚ) / 1152921504606846976, (1297595 : ℚ) / 1152921504606846976⟩, ⟨(-181581 : ℚ) / 576460752303423488, (181581 : ℚ) / 576460752303423488⟩], ![⟨(-2866027 : ℚ) / 288230376151711744, (5732057 : ℚ) / 576460752303423488⟩, ⟨(-14251011 : ℚ) / 1152921504606846976, (14251009 : ℚ) / 1152921504606846976⟩, ⟨(-2220971 : ℚ) / 576460752303423488, (4441943 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state18, box18⟩

end ABCFlow.Leg6Tangent.Q2
