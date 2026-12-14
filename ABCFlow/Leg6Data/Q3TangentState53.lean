/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-353217353 : ℚ) / 576460752303423488, (44152165 : ℚ) / 72057594037927936⟩, ⟨(-16661733 : ℚ) / 288230376151711744, (66646935 : ℚ) / 1152921504606846976⟩, ⟨(-114535073 : ℚ) / 1152921504606846976, (14316883 : ℚ) / 144115188075855872⟩], ![⟨(-10695568703 : ℚ) / 576460752303423488, (10695568711 : ℚ) / 576460752303423488⟩, ⟨(-1008909055 : ℚ) / 576460752303423488, (2017818111 : ℚ) / 1152921504606846976⟩, ⟨(-3529935029 : ℚ) / 1152921504606846976, (3529935033 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state53, box53⟩

end ABCFlow.Leg6Tangent.Q3
