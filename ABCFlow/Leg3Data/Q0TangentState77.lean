/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-22713403697 : ℚ) / 576460752303423488, (45426807213 : ℚ) / 1152921504606846976⟩, ⟨(-7406236175 : ℚ) / 288230376151711744, (14812472345 : ℚ) / 576460752303423488⟩, ⟨(-38068080517 : ℚ) / 1152921504606846976, (38068080527 : ℚ) / 1152921504606846976⟩], ![⟨(-445785650385 : ℚ) / 1152921504606846976, (445785651009 : ℚ) / 1152921504606846976⟩, ⟨(-266080826365 : ℚ) / 1152921504606846976, (266080826379 : ℚ) / 1152921504606846976⟩, ⟨(-85072349443 : ℚ) / 288230376151711744, (170144698887 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state77, box77⟩

end ABCFlow.Leg3Tangent.Q0
