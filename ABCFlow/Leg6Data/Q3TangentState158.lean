/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State158
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box158 : Fin 2 → JetChecker.Box := ![![⟨(-4355053692175 : ℚ) / 1152921504606846976, (4355053687985 : ℚ) / 1152921504606846976⟩, ⟨(-375132652779 : ℚ) / 1152921504606846976, (23445790799 : ℚ) / 72057594037927936⟩, ⟨(-248841452877 : ℚ) / 1152921504606846976, (62210363221 : ℚ) / 288230376151711744⟩], ![⟨(-44399842628661 : ℚ) / 1152921504606846976, (44399842627723 : ℚ) / 1152921504606846976⟩, ⟨(-2230246022823 : ℚ) / 1152921504606846976, (1115123011405 : ℚ) / 576460752303423488⟩, ⟨(-1381399082593 : ℚ) / 1152921504606846976, (690699541295 : ℚ) / 576460752303423488⟩]]

def state158 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state158, box158⟩

end ABCFlow.Leg6Tangent.Q3
