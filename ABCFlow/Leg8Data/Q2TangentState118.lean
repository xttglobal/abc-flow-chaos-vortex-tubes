/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1800654071113 : ℚ) / 1152921504606846976, (112540879403 : ℚ) / 72057594037927936⟩, ⟨(-1132706809583 : ℚ) / 1152921504606846976, (1132706809577 : ℚ) / 1152921504606846976⟩, ⟨(-219925762671 : ℚ) / 576460752303423488, (109962881333 : ℚ) / 288230376151711744⟩], ![⟨(-5509065228435 : ℚ) / 576460752303423488, (11018130456625 : ℚ) / 1152921504606846976⟩, ⟨(-6754112763233 : ℚ) / 1152921504606846976, (3377056381615 : ℚ) / 576460752303423488⟩, ⟨(-161189676331 : ℚ) / 72057594037927936, (2579034821285 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state118, box118⟩

end ABCFlow.Leg8Tangent.Q2
