/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-4348194687 : ℚ) / 1152921504606846976, (4348194645 : ℚ) / 1152921504606846976⟩, ⟨(-1384067327 : ℚ) / 576460752303423488, (2768134681 : ℚ) / 1152921504606846976⟩, ⟨(-1546728093 : ℚ) / 1152921504606846976, (1546728067 : ℚ) / 1152921504606846976⟩], ![⟨(-84139033513 : ℚ) / 1152921504606846976, (84139033515 : ℚ) / 1152921504606846976⟩, ⟨(-22084077685 : ℚ) / 576460752303423488, (44168155379 : ℚ) / 1152921504606846976⟩, ⟨(-6174904093 : ℚ) / 288230376151711744, (24699616355 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state82, box82⟩

end ABCFlow.Leg6Tangent.Q2
