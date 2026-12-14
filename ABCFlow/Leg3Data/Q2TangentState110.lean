/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-273042487499 : ℚ) / 1152921504606846976, (273042486231 : ℚ) / 1152921504606846976⟩, ⟨(-67857523481 : ℚ) / 288230376151711744, (271430093913 : ℚ) / 1152921504606846976⟩, ⟨(-121625291061 : ℚ) / 576460752303423488, (243250582127 : ℚ) / 1152921504606846976⟩], ![⟨(-294456896811 : ℚ) / 144115188075855872, (1177827587313 : ℚ) / 576460752303423488⟩, ⟨(-129184516519 : ℚ) / 72057594037927936, (2066952264299 : ℚ) / 1152921504606846976⟩, ⟨(-442295031031 : ℚ) / 288230376151711744, (1769180124125 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state110, box110⟩

end ABCFlow.Leg3Tangent.Q2
