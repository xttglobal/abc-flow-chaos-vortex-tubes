/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1231284961849 : ℚ) / 1152921504606846976, (1231284962275 : ℚ) / 1152921504606846976⟩, ⟨(-97496649909 : ℚ) / 144115188075855872, (389986599617 : ℚ) / 576460752303423488⟩, ⟨(-301246462893 : ℚ) / 1152921504606846976, (18827903929 : ℚ) / 72057594037927936⟩], ![⟨(-2340185502593 : ℚ) / 288230376151711744, (9360742009475 : ℚ) / 1152921504606846976⟩, ⟨(-5769551270591 : ℚ) / 1152921504606846976, (5769551270537 : ℚ) / 1152921504606846976⟩, ⟨(-2190482215751 : ℚ) / 1152921504606846976, (2190482215703 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state118, box118⟩

end ABCFlow.Leg3Tangent.Q3
