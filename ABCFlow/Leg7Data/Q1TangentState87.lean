/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-348818090793 : ℚ) / 1152921504606846976, (348818087187 : ℚ) / 1152921504606846976⟩, ⟨(-6808037963 : ℚ) / 72057594037927936, (108928607409 : ℚ) / 1152921504606846976⟩, ⟨(-77503276781 : ℚ) / 1152921504606846976, (19375819193 : ℚ) / 288230376151711744⟩], ![⟨(-2773862187149 : ℚ) / 1152921504606846976, (173366386721 : ℚ) / 72057594037927936⟩, ⟨(-830627861739 : ℚ) / 1152921504606846976, (830627861733 : ℚ) / 1152921504606846976⟩, ⟨(-73804073691 : ℚ) / 144115188075855872, (18451018423 : ℚ) / 36028797018963968⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state87, box87⟩

end ABCFlow.Leg7Tangent.Q1
