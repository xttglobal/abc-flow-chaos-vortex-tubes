/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-4356632579 : ℚ) / 1152921504606846976, (136144765 : ℚ) / 36028797018963968⟩, ⟨(-693731387 : ℚ) / 288230376151711744, (173432847 : ℚ) / 72057594037927936⟩, ⟨(-1550426439 : ℚ) / 1152921504606846976, (1550426441 : ℚ) / 1152921504606846976⟩], ![⟨(-84269224965 : ℚ) / 1152921504606846976, (84269224993 : ℚ) / 1152921504606846976⟩, ⟨(-44278690783 : ℚ) / 1152921504606846976, (44278690779 : ℚ) / 1152921504606846976⟩, ⟨(-6190086917 : ℚ) / 288230376151711744, (24760347671 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state82, box82⟩

end ABCFlow.Leg6Tangent.Q3
