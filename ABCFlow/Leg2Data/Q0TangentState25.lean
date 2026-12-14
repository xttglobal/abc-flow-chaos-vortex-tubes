/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-790531 : ℚ) / 576460752303423488, (395267 : ℚ) / 288230376151711744⟩, ⟨(-624219 : ℚ) / 576460752303423488, (312107 : ℚ) / 288230376151711744⟩, ⟨(-241251 : ℚ) / 1152921504606846976, (241251 : ℚ) / 1152921504606846976⟩], ![⟨(-188848837 : ℚ) / 576460752303423488, (188848839 : ℚ) / 576460752303423488⟩, ⟨(-74249629 : ℚ) / 288230376151711744, (296998517 : ℚ) / 1152921504606846976⟩, ⟨(-25562113 : ℚ) / 576460752303423488, (51124227 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state25, box25⟩

end ABCFlow.Leg2Tangent.Q0
