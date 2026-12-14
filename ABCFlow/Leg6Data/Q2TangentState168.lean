/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State168
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box168 : Fin 2 → JetChecker.Box := ![![⟨(-1991948145689 : ℚ) / 1152921504606846976, (248993518885 : ℚ) / 144115188075855872⟩, ⟨(-35591661063 : ℚ) / 36028797018963968, (1138933154095 : ℚ) / 1152921504606846976⟩, ⟨(-311653637419 : ℚ) / 576460752303423488, (623307274823 : ℚ) / 1152921504606846976⟩], ![⟨(-4750804150979 : ℚ) / 288230376151711744, (4750804151795 : ℚ) / 288230376151711744⟩, ⟨(-189829711735 : ℚ) / 36028797018963968, (6074550775573 : ℚ) / 1152921504606846976⟩, ⟨(-3078119347455 : ℚ) / 1152921504606846976, (1539059673727 : ℚ) / 576460752303423488⟩]]

def state168 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state168, box168⟩

end ABCFlow.Leg6Tangent.Q2
