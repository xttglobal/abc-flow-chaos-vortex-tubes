/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-59144083 : ℚ) / 144115188075855872, (473151987 : ℚ) / 1152921504606846976⟩, ⟨(-14167901 : ℚ) / 144115188075855872, (113343197 : ℚ) / 1152921504606846976⟩, ⟨(-6189635 : ℚ) / 72057594037927936, (99034159 : ℚ) / 1152921504606846976⟩], ![⟨(-10542515357 : ℚ) / 288230376151711744, (21085030755 : ℚ) / 576460752303423488⟩, ⟨(-609599221 : ℚ) / 288230376151711744, (2438396877 : ℚ) / 1152921504606846976⟩, ⟨(-1607078823 : ℚ) / 1152921504606846976, (1607078825 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state51, box51⟩

end ABCFlow.Leg3Tangent.Q2
