/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2133037891579 : ℚ) / 1152921504606846976, (2083044815 : ℚ) / 1125899906842624⟩, ⟨(-261995039291 : ℚ) / 288230376151711744, (523990078603 : ℚ) / 576460752303423488⟩, ⟨(-378788411787 : ℚ) / 1152921504606846976, (94697102955 : ℚ) / 288230376151711744⟩], ![⟨(-7277840559169 : ℚ) / 576460752303423488, (14555681117939 : ℚ) / 1152921504606846976⟩, ⟨(-1743905345121 : ℚ) / 288230376151711744, (3487810690215 : ℚ) / 576460752303423488⟩, ⟨(-2477999109033 : ℚ) / 1152921504606846976, (2477999108979 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state121, box121⟩

end ABCFlow.Leg4Tangent.Q0
