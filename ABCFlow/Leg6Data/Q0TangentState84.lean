/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-4955498775 : ℚ) / 1152921504606846976, (154859335 : ℚ) / 36028797018963968⟩, ⟨(-1921226705 : ℚ) / 576460752303423488, (1921226725 : ℚ) / 576460752303423488⟩, ⟨(-1451971323 : ℚ) / 1152921504606846976, (1451971305 : ℚ) / 1152921504606846976⟩], ![⟨(-93783807027 : ℚ) / 1152921504606846976, (23445951745 : ℚ) / 288230376151711744⟩, ⟨(-61339629913 : ℚ) / 1152921504606846976, (15334907477 : ℚ) / 288230376151711744⟩, ⟨(-23201346605 : ℚ) / 1152921504606846976, (11600673301 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state84, box84⟩

end ABCFlow.Leg6Tangent.Q0
