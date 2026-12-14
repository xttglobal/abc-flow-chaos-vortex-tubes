/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-74901159195 : ℚ) / 144115188075855872, (599209272595 : ℚ) / 1152921504606846976⟩, ⟨(-22615882815 : ℚ) / 288230376151711744, (90463531265 : ℚ) / 1152921504606846976⟩, ⟨(-13474733853 : ℚ) / 288230376151711744, (3368683463 : ℚ) / 72057594037927936⟩], ![⟨(-4497713061227 : ℚ) / 1152921504606846976, (4497713066477 : ℚ) / 1152921504606846976⟩, ⟨(-162160828213 : ℚ) / 288230376151711744, (648643312853 : ℚ) / 1152921504606846976⟩, ⟨(-384277854957 : ℚ) / 1152921504606846976, (384277854959 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state92, box92⟩

end ABCFlow.Leg8Tangent.Q0
