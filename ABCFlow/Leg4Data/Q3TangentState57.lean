/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1986622471 : ℚ) / 1152921504606846976, (993310161 : ℚ) / 576460752303423488⟩, ⟨(-776161449 : ℚ) / 1152921504606846976, (194040359 : ℚ) / 288230376151711744⟩, ⟨(-630806615 : ℚ) / 1152921504606846976, (78850827 : ℚ) / 144115188075855872⟩], ![⟨(-113727322501 : ℚ) / 1152921504606846976, (14215915489 : ℚ) / 144115188075855872⟩, ⟨(-9276322395 : ℚ) / 1152921504606846976, (9276322397 : ℚ) / 1152921504606846976⟩, ⟨(-7100680795 : ℚ) / 1152921504606846976, (7100680793 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state57, box57⟩

end ABCFlow.Leg4Tangent.Q3
