/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-616672255919 : ℚ) / 1152921504606846976, (154168064041 : ℚ) / 288230376151711744⟩, ⟨(-29905350275 : ℚ) / 144115188075855872, (239242802197 : ℚ) / 1152921504606846976⟩, ⟨(-25445514935 : ℚ) / 288230376151711744, (101782059743 : ℚ) / 1152921504606846976⟩], ![⟨(-563824762695 : ℚ) / 144115188075855872, (4510598103191 : ℚ) / 1152921504606846976⟩, ⟨(-1514363942855 : ℚ) / 1152921504606846976, (757181971417 : ℚ) / 576460752303423488⟩, ⟨(-37978728135 : ℚ) / 72057594037927936, (607659650167 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state103, box103⟩

end ABCFlow.Leg8Tangent.Q1
