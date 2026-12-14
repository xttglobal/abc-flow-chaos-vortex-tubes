/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-619765885 : ℚ) / 288230376151711744, (2479063487 : ℚ) / 1152921504606846976⟩, ⟨(-527440285 : ℚ) / 576460752303423488, (263720143 : ℚ) / 288230376151711744⟩, ⟨(-950736265 : ℚ) / 1152921504606846976, (950736251 : ℚ) / 1152921504606846976⟩], ![⟨(-57972336141 : ℚ) / 1152921504606846976, (7246542017 : ℚ) / 144115188075855872⟩, ⟨(-8410821459 : ℚ) / 576460752303423488, (4205410729 : ℚ) / 288230376151711744⟩, ⟨(-15182944841 : ℚ) / 1152921504606846976, (15182944831 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state76, box76⟩

end ABCFlow.Leg6Tangent.Q2
