/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-62615 : ℚ) / 576460752303423488, (31307 : ℚ) / 288230376151711744⟩, ⟨(-166749 : ℚ) / 1152921504606846976, (166753 : ℚ) / 1152921504606846976⟩, ⟨(-7743 : ℚ) / 144115188075855872, (30971 : ℚ) / 576460752303423488⟩], ![⟨(-1191859 : ℚ) / 1152921504606846976, (1191861 : ℚ) / 1152921504606846976⟩, ⟨(-1585971 : ℚ) / 1152921504606846976, (1585971 : ℚ) / 1152921504606846976⟩, ⟨(-598543 : ℚ) / 1152921504606846976, (37409 : ℚ) / 72057594037927936⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state10, box10⟩

end ABCFlow.Leg6Tangent.Q3
