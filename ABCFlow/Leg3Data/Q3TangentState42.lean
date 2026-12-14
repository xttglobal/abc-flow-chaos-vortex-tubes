/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-32087727 : ℚ) / 576460752303423488, (64175521 : ℚ) / 1152921504606846976⟩, ⟨(-3804867 : ℚ) / 288230376151711744, (15219475 : ℚ) / 1152921504606846976⟩, ⟨(-9585061 : ℚ) / 1152921504606846976, (9585061 : ℚ) / 1152921504606846976⟩], ![⟨(-4595823159 : ℚ) / 576460752303423488, (4595823079 : ℚ) / 576460752303423488⟩, ⟨(-308461705 : ℚ) / 288230376151711744, (1233846797 : ℚ) / 1152921504606846976⟩, ⟨(-28286383 : ℚ) / 72057594037927936, (226291063 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state42, box42⟩

end ABCFlow.Leg3Tangent.Q3
