/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-5631936767 : ℚ) / 576460752303423488, (5631937073 : ℚ) / 576460752303423488⟩, ⟨(-7031959351 : ℚ) / 576460752303423488, (14063918707 : ℚ) / 1152921504606846976⟩, ⟨(-12862427923 : ℚ) / 1152921504606846976, (12862427919 : ℚ) / 1152921504606846976⟩], ![⟨(-46675932949 : ℚ) / 288230376151711744, (186703730333 : ℚ) / 1152921504606846976⟩, ⟨(-32137168029 : ℚ) / 288230376151711744, (128548672101 : ℚ) / 1152921504606846976⟩, ⟨(-116825269081 : ℚ) / 1152921504606846976, (29206317269 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state68, box68⟩

end ABCFlow.Leg3Tangent.Q3
