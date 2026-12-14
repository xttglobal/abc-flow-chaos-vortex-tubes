/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-2709268777 : ℚ) / 1152921504606846976, (2709268579 : ℚ) / 1152921504606846976⟩, ⟨(-256981389 : ℚ) / 576460752303423488, (513962779 : ℚ) / 1152921504606846976⟩, ⟨(-573668845 : ℚ) / 1152921504606846976, (143417211 : ℚ) / 288230376151711744⟩], ![⟨(-37505942879 : ℚ) / 576460752303423488, (18752971453 : ℚ) / 288230376151711744⟩, ⟨(-4208591931 : ℚ) / 576460752303423488, (8417183861 : ℚ) / 1152921504606846976⟩, ⟨(-9421403883 : ℚ) / 1152921504606846976, (9421403883 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state70, box70⟩

end ABCFlow.Leg6Tangent.Q3
