/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-40221393893 : ℚ) / 144115188075855872, (321771153659 : ℚ) / 1152921504606846976⟩, ⟨(-12620308587 : ℚ) / 576460752303423488, (25240617421 : ℚ) / 1152921504606846976⟩, ⟨(-367696913 : ℚ) / 288230376151711744, (1470787651 : ℚ) / 1152921504606846976⟩], ![⟨(-2610418675337 : ℚ) / 576460752303423488, (5220837350287 : ℚ) / 1152921504606846976⟩, ⟨(-389666356793 : ℚ) / 1152921504606846976, (389666356789 : ℚ) / 1152921504606846976⟩, ⟨(-11567117963 : ℚ) / 1152921504606846976, (2891779491 : ℚ) / 288230376151711744⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state114, box114⟩

end ABCFlow.Leg6Tangent.Q0
