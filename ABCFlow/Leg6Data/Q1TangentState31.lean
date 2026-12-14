/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-17871577 : ℚ) / 576460752303423488, (17871565 : ℚ) / 576460752303423488⟩, ⟨(-6308353 : ℚ) / 288230376151711744, (25233401 : ℚ) / 1152921504606846976⟩, ⟨(-10493861 : ℚ) / 576460752303423488, (20987723 : ℚ) / 1152921504606846976⟩], ![⟨(-197437621 : ℚ) / 288230376151711744, (394875263 : ℚ) / 576460752303423488⟩, ⟨(-316857261 : ℚ) / 576460752303423488, (633714555 : ℚ) / 1152921504606846976⟩, ⟨(-140939115 : ℚ) / 288230376151711744, (563756459 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state31, box31⟩

end ABCFlow.Leg6Tangent.Q1
