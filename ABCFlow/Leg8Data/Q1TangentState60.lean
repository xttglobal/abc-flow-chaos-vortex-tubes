/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5872880241 : ℚ) / 1152921504606846976, (2936440209 : ℚ) / 576460752303423488⟩, ⟨(-767622855 : ℚ) / 288230376151711744, (767622855 : ℚ) / 288230376151711744⟩, ⟨(-3183487837 : ℚ) / 1152921504606846976, (3183487839 : ℚ) / 1152921504606846976⟩], ![⟨(-84370013839 : ℚ) / 576460752303423488, (168740028887 : ℚ) / 1152921504606846976⟩, ⟨(-6756908225 : ℚ) / 288230376151711744, (27027632903 : ℚ) / 1152921504606846976⟩, ⟨(-27513294231 : ℚ) / 1152921504606846976, (13756647117 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state60, box60⟩

end ABCFlow.Leg8Tangent.Q1
