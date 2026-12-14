/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-1049278106133 : ℚ) / 1152921504606846976, (1049278096689 : ℚ) / 1152921504606846976⟩, ⟨(-138847230081 : ℚ) / 1152921504606846976, (138847230085 : ℚ) / 1152921504606846976⟩, ⟨(-48048149221 : ℚ) / 576460752303423488, (96096298439 : ℚ) / 1152921504606846976⟩], ![⟨(-4113554443029 : ℚ) / 576460752303423488, (8227108887079 : ℚ) / 1152921504606846976⟩, ⟨(-247424438871 : ℚ) / 288230376151711744, (989697755479 : ℚ) / 1152921504606846976⟩, ⟨(-662378579759 : ℚ) / 1152921504606846976, (662378579763 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state99, box99⟩

end ABCFlow.Leg7Tangent.Q1
