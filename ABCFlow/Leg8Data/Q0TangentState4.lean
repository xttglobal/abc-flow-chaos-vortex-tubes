/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-35123 : ℚ) / 1152921504606846976, (35121 : ℚ) / 1152921504606846976⟩, ⟨(-29241 : ℚ) / 1152921504606846976, (3655 : ℚ) / 144115188075855872⟩, ⟨(-55 : ℚ) / 2251799813685248, (55 : ℚ) / 2251799813685248⟩], ![⟨(-7433079 : ℚ) / 1152921504606846976, (929135 : ℚ) / 144115188075855872⟩, ⟨(-6217175 : ℚ) / 1152921504606846976, (6217175 : ℚ) / 1152921504606846976⟩, ⟨(-2995527 : ℚ) / 576460752303423488, (5991055 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state4, box4⟩

end ABCFlow.Leg8Tangent.Q0
