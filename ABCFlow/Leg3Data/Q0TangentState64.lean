/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-4323488073 : ℚ) / 576460752303423488, (8646975593 : ℚ) / 1152921504606846976⟩, ⟨(-3553777427 : ℚ) / 576460752303423488, (7107554849 : ℚ) / 1152921504606846976⟩, ⟨(-6782986855 : ℚ) / 1152921504606846976, (3391493429 : ℚ) / 576460752303423488⟩], ![⟨(-201907377715 : ℚ) / 1152921504606846976, (201907379611 : ℚ) / 1152921504606846976⟩, ⟨(-16958460769 : ℚ) / 288230376151711744, (33916921543 : ℚ) / 576460752303423488⟩, ⟨(-64320233321 : ℚ) / 1152921504606846976, (32160116661 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state64, box64⟩

end ABCFlow.Leg3Tangent.Q0
