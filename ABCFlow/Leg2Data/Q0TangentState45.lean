/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-66185733 : ℚ) / 576460752303423488, (132371389 : ℚ) / 1152921504606846976⟩, ⟨(-6838405 : ℚ) / 288230376151711744, (27353605 : ℚ) / 1152921504606846976⟩, ⟨(-20803275 : ℚ) / 1152921504606846976, (20803275 : ℚ) / 1152921504606846976⟩], ![⟨(-15327717395 : ℚ) / 1152921504606846976, (15327717451 : ℚ) / 1152921504606846976⟩, ⟨(-171519659 : ℚ) / 144115188075855872, (1372157271 : ℚ) / 1152921504606846976⟩, ⟨(-156438267 : ℚ) / 288230376151711744, (312876533 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state45, box45⟩

end ABCFlow.Leg2Tangent.Q0
