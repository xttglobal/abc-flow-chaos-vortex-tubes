/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-6066623621 : ℚ) / 576460752303423488, (12133247697 : ℚ) / 1152921504606846976⟩, ⟨(-2541072041 : ℚ) / 288230376151711744, (5082144085 : ℚ) / 576460752303423488⟩, ⟨(-2434062149 : ℚ) / 288230376151711744, (4868124297 : ℚ) / 576460752303423488⟩], ![⟨(-215947925315 : ℚ) / 1152921504606846976, (215947926027 : ℚ) / 1152921504606846976⟩, ⟨(-19617052319 : ℚ) / 288230376151711744, (78468209281 : ℚ) / 1152921504606846976⟩, ⟨(-74703521267 : ℚ) / 1152921504606846976, (37351760635 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state64, box64⟩

end ABCFlow.Leg8Tangent.Q3
