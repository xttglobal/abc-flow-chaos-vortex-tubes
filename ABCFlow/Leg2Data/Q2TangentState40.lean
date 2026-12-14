/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-44738161 : ℚ) / 1152921504606846976, (22369135 : ℚ) / 576460752303423488⟩, ⟨(-6107195 : ℚ) / 576460752303423488, (6107201 : ℚ) / 576460752303423488⟩, ⟨(-1668911 : ℚ) / 288230376151711744, (1668911 : ℚ) / 288230376151711744⟩], ![⟨(-3257012295 : ℚ) / 576460752303423488, (6514024583 : ℚ) / 1152921504606846976⟩, ⟨(-580536015 : ℚ) / 576460752303423488, (1161072025 : ℚ) / 1152921504606846976⟩, ⟨(-2923909 : ℚ) / 9007199254740992, (2923909 : ℚ) / 9007199254740992⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state40, box40⟩

end ABCFlow.Leg2Tangent.Q2
