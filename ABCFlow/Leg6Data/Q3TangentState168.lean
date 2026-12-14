/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State168
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box168 : Fin 2 → JetChecker.Box := ![![⟨(-500097244715 : ℚ) / 288230376151711744, (2000388977169 : ℚ) / 1152921504606846976⟩, ⟨(-285632461059 : ℚ) / 288230376151711744, (142816230531 : ℚ) / 144115188075855872⟩, ⟨(-624392782845 : ℚ) / 1152921504606846976, (156098195713 : ℚ) / 288230376151711744⟩], ![⟨(-4774439481783 : ℚ) / 288230376151711744, (596804935211 : ℚ) / 36028797018963968⟩, ⟨(-6102699487665 : ℚ) / 1152921504606846976, (6102699487647 : ℚ) / 1152921504606846976⟩, ⟨(-772078734535 : ℚ) / 288230376151711744, (1544157469069 : ℚ) / 576460752303423488⟩]]

def state168 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state168, box168⟩

end ABCFlow.Leg6Tangent.Q3
