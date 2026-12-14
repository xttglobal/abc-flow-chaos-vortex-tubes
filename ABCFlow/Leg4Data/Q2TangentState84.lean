/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-151202865733 : ℚ) / 1152921504606846976, (151202865799 : ℚ) / 1152921504606846976⟩, ⟨(-60037998331 : ℚ) / 1152921504606846976, (60037998329 : ℚ) / 1152921504606846976⟩, ⟨(-71362797111 : ℚ) / 1152921504606846976, (71362797113 : ℚ) / 1152921504606846976⟩], ![⟨(-1306513251813 : ℚ) / 1152921504606846976, (1306513251967 : ℚ) / 1152921504606846976⟩, ⟨(-491045026999 : ℚ) / 1152921504606846976, (245522513503 : ℚ) / 576460752303423488⟩, ⟨(-145724915841 : ℚ) / 288230376151711744, (582899663355 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state84, box84⟩

end ABCFlow.Leg4Tangent.Q2
