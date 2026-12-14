/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State137
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box137 : Fin 2 → JetChecker.Box := ![![⟨(-445962762403 : ℚ) / 1152921504606846976, (13936336375 : ℚ) / 36028797018963968⟩, ⟨(-36419206353 : ℚ) / 288230376151711744, (145676825589 : ℚ) / 1152921504606846976⟩, ⟨(-147662168879 : ℚ) / 1152921504606846976, (147662168885 : ℚ) / 1152921504606846976⟩], ![⟨(-5477799759833 : ℚ) / 1152921504606846976, (5477799758191 : ℚ) / 1152921504606846976⟩, ⟨(-552950182261 : ℚ) / 576460752303423488, (552950182203 : ℚ) / 576460752303423488⟩, ⟨(-927641897253 : ℚ) / 1152921504606846976, (927641897247 : ℚ) / 1152921504606846976⟩]]

def state137 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state137, box137⟩

end ABCFlow.Leg6Tangent.Q1
