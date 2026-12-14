/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-304304415 : ℚ) / 576460752303423488, (304304413 : ℚ) / 576460752303423488⟩, ⟨(-63900023 : ℚ) / 1152921504606846976, (31950009 : ℚ) / 576460752303423488⟩, ⟨(-63048821 : ℚ) / 576460752303423488, (63048819 : ℚ) / 576460752303423488⟩], ![⟨(-4608681045 : ℚ) / 288230376151711744, (9217362065 : ℚ) / 576460752303423488⟩, ⟨(-485190799 : ℚ) / 288230376151711744, (1940763209 : ℚ) / 1152921504606846976⟩, ⟨(-974775119 : ℚ) / 288230376151711744, (3899100483 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state52, box52⟩

end ABCFlow.Leg6Tangent.Q1
