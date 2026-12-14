/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1476131291 : ℚ) / 1152921504606846976, (184516403 : ℚ) / 144115188075855872⟩, ⟨(-35643615 : ℚ) / 576460752303423488, (71287231 : ℚ) / 1152921504606846976⟩, ⟨(-37487133 : ℚ) / 576460752303423488, (74974261 : ℚ) / 1152921504606846976⟩], ![⟨(-5568663029 : ℚ) / 144115188075855872, (44549304151 : ℚ) / 1152921504606846976⟩, ⟨(-504899675 : ℚ) / 288230376151711744, (2019598695 : ℚ) / 1152921504606846976⟩, ⟨(-1082595409 : ℚ) / 576460752303423488, (541297703 : ℚ) / 288230376151711744⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state58, box58⟩

end ABCFlow.Leg6Tangent.Q0
