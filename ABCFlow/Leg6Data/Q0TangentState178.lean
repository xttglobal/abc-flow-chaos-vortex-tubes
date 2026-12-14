/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State178
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box178 : Fin 2 → JetChecker.Box := ![![⟨(-4436897308299 : ℚ) / 1152921504606846976, (4436897310397 : ℚ) / 1152921504606846976⟩, ⟨(-1365582153763 : ℚ) / 576460752303423488, (2731164307569 : ℚ) / 1152921504606846976⟩, ⟨(-655094032203 : ℚ) / 288230376151711744, (655094032213 : ℚ) / 288230376151711744⟩], ![⟨(-26512440026641 : ℚ) / 1152921504606846976, (26512440026277 : ℚ) / 1152921504606846976⟩, ⟨(-13717290873855 : ℚ) / 1152921504606846976, (13717290873851 : ℚ) / 1152921504606846976⟩, ⟨(-12857103100225 : ℚ) / 1152921504606846976, (3214275775055 : ℚ) / 288230376151711744⟩]]

def state178 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state178, box178⟩

end ABCFlow.Leg6Tangent.Q0
