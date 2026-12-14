/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-550807 : ℚ) / 1152921504606846976, (550805 : ℚ) / 1152921504606846976⟩, ⟨(-26931 : ℚ) / 72057594037927936, (107723 : ℚ) / 288230376151711744⟩, ⟨(-115077 : ℚ) / 1152921504606846976, (57537 : ℚ) / 576460752303423488⟩], ![⟨(-120688117 : ℚ) / 1152921504606846976, (120688125 : ℚ) / 1152921504606846976⟩, ⟨(-11807685 : ℚ) / 144115188075855872, (47230743 : ℚ) / 576460752303423488⟩, ⟨(-24788095 : ℚ) / 1152921504606846976, (24788099 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state18, box18⟩

end ABCFlow.Leg8Tangent.Q0
