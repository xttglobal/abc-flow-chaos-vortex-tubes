/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1111817278511 : ℚ) / 1152921504606846976, (277954319261 : ℚ) / 288230376151711744⟩, ⟨(-403333609179 : ℚ) / 576460752303423488, (806667218361 : ℚ) / 1152921504606846976⟩, ⟨(-367664034435 : ℚ) / 1152921504606846976, (183832017217 : ℚ) / 576460752303423488⟩], ![⟨(-3882694040375 : ℚ) / 576460752303423488, (3882694040843 : ℚ) / 576460752303423488⟩, ⟨(-5413874741733 : ℚ) / 1152921504606846976, (1353468685433 : ℚ) / 288230376151711744⟩, ⟨(-2421063500885 : ℚ) / 1152921504606846976, (151316468805 : ℚ) / 72057594037927936⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state118, box118⟩

end ABCFlow.Leg4Tangent.Q3
