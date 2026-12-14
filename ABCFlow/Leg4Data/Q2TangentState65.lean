/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-10719234001 : ℚ) / 1152921504606846976, (10719234129 : ℚ) / 1152921504606846976⟩, ⟨(-4438612735 : ℚ) / 576460752303423488, (4438612735 : ℚ) / 576460752303423488⟩, ⟨(-132048817 : ℚ) / 18014398509481984, (132048817 : ℚ) / 18014398509481984⟩], ![⟨(-239877239445 : ℚ) / 1152921504606846976, (119938619889 : ℚ) / 576460752303423488⟩, ⟨(-19497423543 : ℚ) / 288230376151711744, (38994847085 : ℚ) / 576460752303423488⟩, ⟨(-36921382009 : ℚ) / 576460752303423488, (36921382009 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state65, box65⟩

end ABCFlow.Leg4Tangent.Q2
