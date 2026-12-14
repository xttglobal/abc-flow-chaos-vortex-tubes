/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1981985213 : ℚ) / 1152921504606846976, (495495993 : ℚ) / 288230376151711744⟩, ⟨(-48419855 : ℚ) / 72057594037927936, (774717669 : ℚ) / 1152921504606846976⟩, ⟨(-630026657 : ℚ) / 1152921504606846976, (157506665 : ℚ) / 288230376151711744⟩], ![⟨(-113435487037 : ℚ) / 1152921504606846976, (113435486465 : ℚ) / 1152921504606846976⟩, ⟨(-9225858717 : ℚ) / 1152921504606846976, (9225858717 : ℚ) / 1152921504606846976⟩, ⟨(-3533495755 : ℚ) / 576460752303423488, (3533495753 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state57, box57⟩

end ABCFlow.Leg4Tangent.Q0
