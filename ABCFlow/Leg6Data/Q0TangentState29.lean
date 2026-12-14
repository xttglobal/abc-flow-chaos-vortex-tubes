/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-7005587 : ℚ) / 288230376151711744, (3502793 : ℚ) / 144115188075855872⟩, ⟨(-16833555 : ℚ) / 1152921504606846976, (8416777 : ℚ) / 576460752303423488⟩, ⟨(-14198941 : ℚ) / 1152921504606846976, (14198941 : ℚ) / 1152921504606846976⟩], ![⟨(-269612241 : ℚ) / 576460752303423488, (539224447 : ℚ) / 1152921504606846976⟩, ⟨(-366265061 : ℚ) / 1152921504606846976, (366265049 : ℚ) / 1152921504606846976⟩, ⟨(-169924371 : ℚ) / 576460752303423488, (339848737 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state29, box29⟩

end ABCFlow.Leg6Tangent.Q0
