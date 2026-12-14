/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-6681 : ℚ) / 288230376151711744, (13363 : ℚ) / 576460752303423488⟩, ⟨(-5561 : ℚ) / 288230376151711744, (11121 : ℚ) / 576460752303423488⟩, ⟨(-21423 : ℚ) / 1152921504606846976, (21421 : ℚ) / 1152921504606846976⟩], ![⟨(-7385925 : ℚ) / 1152921504606846976, (7385925 : ℚ) / 1152921504606846976⟩, ⟨(-6175595 : ℚ) / 1152921504606846976, (6175595 : ℚ) / 1152921504606846976⟩, ⟨(-1487809 : ℚ) / 288230376151711744, (2975619 : ℚ) / 576460752303423488⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state4, box4⟩

end ABCFlow.Leg4Tangent.Q3
