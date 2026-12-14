/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-275666173 : ℚ) / 1152921504606846976, (275666779 : ℚ) / 1152921504606846976⟩, ⟨(-14149585 : ℚ) / 288230376151711744, (56598357 : ℚ) / 1152921504606846976⟩, ⟨(-24529147 : ℚ) / 576460752303423488, (24529147 : ℚ) / 576460752303423488⟩], ![⟨(-3739074151 : ℚ) / 144115188075855872, (29912592431 : ℚ) / 1152921504606846976⟩, ⟨(-1752189095 : ℚ) / 1152921504606846976, (1752189079 : ℚ) / 1152921504606846976⟩, ⟨(-1012313501 : ℚ) / 1152921504606846976, (1012313501 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state49, box49⟩

end ABCFlow.Leg4Tangent.Q1
