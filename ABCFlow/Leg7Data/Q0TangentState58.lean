/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-3523010785 : ℚ) / 1152921504606846976, (3523008549 : ℚ) / 1152921504606846976⟩, ⟨(-384332605 : ℚ) / 288230376151711744, (48041575 : ℚ) / 36028797018963968⟩, ⟨(-1287198947 : ℚ) / 1152921504606846976, (1287198947 : ℚ) / 1152921504606846976⟩], ![⟨(-143957224747 : ℚ) / 1152921504606846976, (71978612419 : ℚ) / 576460752303423488⟩, ⟨(-15973055261 : ℚ) / 1152921504606846976, (15973055265 : ℚ) / 1152921504606846976⟩, ⟨(-1599565153 : ℚ) / 144115188075855872, (6398260613 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state58, box58⟩

end ABCFlow.Leg7Tangent.Q0
