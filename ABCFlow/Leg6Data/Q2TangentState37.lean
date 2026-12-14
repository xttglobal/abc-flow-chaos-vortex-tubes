/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-76030003 : ℚ) / 1152921504606846976, (76030001 : ℚ) / 1152921504606846976⟩, ⟨(-61991633 : ℚ) / 1152921504606846976, (61991623 : ℚ) / 1152921504606846976⟩, ⟨(-39507413 : ℚ) / 1152921504606846976, (19753705 : ℚ) / 576460752303423488⟩], ![⟨(-2101760125 : ℚ) / 1152921504606846976, (2101760129 : ℚ) / 1152921504606846976⟩, ⟨(-450371765 : ℚ) / 288230376151711744, (1801487053 : ℚ) / 1152921504606846976⟩, ⟨(-302895929 : ℚ) / 288230376151711744, (1211583715 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state37, box37⟩

end ABCFlow.Leg6Tangent.Q2
