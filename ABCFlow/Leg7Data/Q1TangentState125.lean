/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-364542634251 : ℚ) / 72057594037927936, (1458170536097 : ℚ) / 288230376151711744⟩, ⟨(-1236593244783 : ℚ) / 1152921504606846976, (309148311189 : ℚ) / 288230376151711744⟩, ⟨(-216632168639 : ℚ) / 576460752303423488, (216632168633 : ℚ) / 576460752303423488⟩], ![⟨(-37223281311879 : ℚ) / 1152921504606846976, (37223281312201 : ℚ) / 1152921504606846976⟩, ⟨(-3872326772649 : ℚ) / 576460752303423488, (3872326772659 : ℚ) / 576460752303423488⟩, ⟨(-334067444271 : ℚ) / 144115188075855872, (2672539554181 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state125, box125⟩

end ABCFlow.Leg7Tangent.Q1
