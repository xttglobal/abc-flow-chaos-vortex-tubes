/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-51621243 : ℚ) / 1152921504606846976, (51621209 : ℚ) / 1152921504606846976⟩, ⟨(-3262429 : ℚ) / 288230376151711744, (1631213 : ℚ) / 144115188075855872⟩, ⟨(-7671643 : ℚ) / 1152921504606846976, (1917911 : ℚ) / 288230376151711744⟩], ![⟨(-7730239807 : ℚ) / 1152921504606846976, (7730239933 : ℚ) / 1152921504606846976⟩, ⟨(-595241189 : ℚ) / 576460752303423488, (1190482395 : ℚ) / 1152921504606846976⟩, ⟨(-102159407 : ℚ) / 288230376151711744, (408637629 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state41, box41⟩

end ABCFlow.Leg3Tangent.Q0
