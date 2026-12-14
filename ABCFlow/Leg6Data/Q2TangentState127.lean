/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-168654533225 : ℚ) / 288230376151711744, (674618139147 : ℚ) / 1152921504606846976⟩, ⟨(-63115649961 : ℚ) / 1152921504606846976, (63115650149 : ℚ) / 1152921504606846976⟩, ⟨(-40932868171 : ℚ) / 1152921504606846976, (10233217043 : ℚ) / 288230376151711744⟩], ![⟨(-10524949634037 : ℚ) / 1152921504606846976, (10524949637763 : ℚ) / 1152921504606846976⟩, ⟨(-546969058081 : ℚ) / 1152921504606846976, (546969058185 : ℚ) / 1152921504606846976⟩, ⟨(-65208859397 : ℚ) / 288230376151711744, (130417718793 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state127, box127⟩

end ABCFlow.Leg6Tangent.Q2
