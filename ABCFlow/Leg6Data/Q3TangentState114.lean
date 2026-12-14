/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-20218907301 : ℚ) / 72057594037927936, (323502515935 : ℚ) / 1152921504606846976⟩, ⟨(-25565605355 : ℚ) / 1152921504606846976, (25565605347 : ℚ) / 1152921504606846976⟩, ⟨(-183809039 : ℚ) / 144115188075855872, (183809039 : ℚ) / 144115188075855872⟩], ![⟨(-1312207300937 : ℚ) / 288230376151711744, (5248829203519 : ℚ) / 1152921504606846976⟩, ⟨(-197494483835 : ℚ) / 576460752303423488, (197494483817 : ℚ) / 576460752303423488⟩, ⟨(-11607085871 : ℚ) / 1152921504606846976, (11607085869 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state114, box114⟩

end ABCFlow.Leg6Tangent.Q3
