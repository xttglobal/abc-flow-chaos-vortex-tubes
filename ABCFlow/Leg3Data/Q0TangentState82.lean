/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-106376057307 : ℚ) / 1152921504606846976, (106376057059 : ℚ) / 1152921504606846976⟩, ⟨(-22343848977 : ℚ) / 576460752303423488, (11171924485 : ℚ) / 288230376151711744⟩, ⟨(-54125033621 : ℚ) / 1152921504606846976, (54125033637 : ℚ) / 1152921504606846976⟩], ![⟨(-502919235315 : ℚ) / 576460752303423488, (502919235751 : ℚ) / 576460752303423488⟩, ⟨(-399765354679 : ℚ) / 1152921504606846976, (99941338671 : ℚ) / 288230376151711744⟩, ⟨(-241706422855 : ℚ) / 576460752303423488, (483412845711 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state82, box82⟩

end ABCFlow.Leg3Tangent.Q0
