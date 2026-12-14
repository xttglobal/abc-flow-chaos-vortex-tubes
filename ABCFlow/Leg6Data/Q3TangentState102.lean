/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-42276303043 : ℚ) / 1152921504606846976, (42276302853 : ℚ) / 1152921504606846976⟩, ⟨(-33499594065 : ℚ) / 1152921504606846976, (16749797025 : ℚ) / 576460752303423488⟩, ⟨(-63517383 : ℚ) / 288230376151711744, (127034765 : ℚ) / 576460752303423488⟩], ![⟨(-350056671003 : ℚ) / 576460752303423488, (175028335499 : ℚ) / 288230376151711744⟩, ⟨(-267494713475 : ℚ) / 576460752303423488, (534989426903 : ℚ) / 1152921504606846976⟩, ⟨(-3727646557 : ℚ) / 1152921504606846976, (931911639 : ℚ) / 288230376151711744⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state102, box102⟩

end ABCFlow.Leg6Tangent.Q3
