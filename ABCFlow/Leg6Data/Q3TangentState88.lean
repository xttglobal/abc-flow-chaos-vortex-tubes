/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-5834604683 : ℚ) / 1152921504606846976, (5834604575 : ℚ) / 1152921504606846976⟩, ⟨(-6313015891 : ℚ) / 1152921504606846976, (6313015887 : ℚ) / 1152921504606846976⟩, ⟨(-214827715 : ℚ) / 288230376151711744, (859310861 : ℚ) / 1152921504606846976⟩], ![⟨(-108566106835 : ℚ) / 1152921504606846976, (108566106861 : ℚ) / 1152921504606846976⟩, ⟨(-100896964367 : ℚ) / 1152921504606846976, (50448482179 : ℚ) / 576460752303423488⟩, ⟨(-13774831727 : ℚ) / 1152921504606846976, (13774831729 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state88, box88⟩

end ABCFlow.Leg6Tangent.Q3
