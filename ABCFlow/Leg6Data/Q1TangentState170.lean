/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State170
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box170 : Fin 2 → JetChecker.Box := ![![⟨(-1720325746197 : ℚ) / 1152921504606846976, (860162874647 : ℚ) / 576460752303423488⟩, ⟨(-1160396065775 : ℚ) / 1152921504606846976, (580198032933 : ℚ) / 576460752303423488⟩, ⟨(-930264096203 : ℚ) / 1152921504606846976, (116283012027 : ℚ) / 144115188075855872⟩], ![⟨(-3932748690927 : ℚ) / 288230376151711744, (15730994760503 : ℚ) / 1152921504606846976⟩, ⟨(-6157635486039 : ℚ) / 1152921504606846976, (6157635485985 : ℚ) / 1152921504606846976⟩, ⟨(-4578818941915 : ℚ) / 1152921504606846976, (2289409470951 : ℚ) / 576460752303423488⟩]]

def state170 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state170, box170⟩

end ABCFlow.Leg6Tangent.Q1
