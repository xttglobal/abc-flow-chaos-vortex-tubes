/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-305373899 : ℚ) / 144115188075855872, (2442991085 : ℚ) / 1152921504606846976⟩, ⟨(-14981245 : ℚ) / 144115188075855872, (119849961 : ℚ) / 1152921504606846976⟩, ⟨(-27452641 : ℚ) / 288230376151711744, (857895 : ℚ) / 9007199254740992⟩], ![⟨(-36409565921 : ℚ) / 576460752303423488, (72819131711 : ℚ) / 1152921504606846976⟩, ⟨(-2762066903 : ℚ) / 1152921504606846976, (2762066897 : ℚ) / 1152921504606846976⟩, ⟨(-2528749249 : ℚ) / 1152921504606846976, (2528749245 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state62, box62⟩

end ABCFlow.Leg6Tangent.Q0
