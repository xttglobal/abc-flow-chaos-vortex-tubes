/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1079126151 : ℚ) / 1152921504606846976, (1079125835 : ℚ) / 1152921504606846976⟩, ⟨(-341426179 : ℚ) / 1152921504606846976, (85356543 : ℚ) / 288230376151711744⟩, ⟨(-143214655 : ℚ) / 576460752303423488, (2237729 : ℚ) / 9007199254740992⟩], ![⟨(-34931834861 : ℚ) / 576460752303423488, (69863669951 : ℚ) / 1152921504606846976⟩, ⟨(-2380280793 : ℚ) / 576460752303423488, (4760561583 : ℚ) / 1152921504606846976⟩, ⟨(-3500775107 : ℚ) / 1152921504606846976, (3500775107 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state54, box54⟩

end ABCFlow.Leg2Tangent.Q0
