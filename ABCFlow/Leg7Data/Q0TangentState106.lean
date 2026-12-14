/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-158181974991 : ℚ) / 288230376151711744, (316363948427 : ℚ) / 576460752303423488⟩, ⟨(-363241110241 : ℚ) / 1152921504606846976, (181620555121 : ℚ) / 576460752303423488⟩, ⟨(-171717644957 : ℚ) / 1152921504606846976, (85858822475 : ℚ) / 576460752303423488⟩], ![⟨(-1205928494033 : ℚ) / 288230376151711744, (4823713976323 : ℚ) / 1152921504606846976⟩, ⟨(-598791991051 : ℚ) / 288230376151711744, (2395167964181 : ℚ) / 1152921504606846976⟩, ⟨(-534110034591 : ℚ) / 576460752303423488, (1068220069195 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state106, box106⟩

end ABCFlow.Leg7Tangent.Q0
