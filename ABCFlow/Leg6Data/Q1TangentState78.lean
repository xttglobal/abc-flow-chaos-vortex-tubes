/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-2959491019 : ℚ) / 1152921504606846976, (2959491005 : ℚ) / 1152921504606846976⟩, ⟨(-682078823 : ℚ) / 576460752303423488, (682078825 : ℚ) / 576460752303423488⟩, ⟨(-578274931 : ℚ) / 576460752303423488, (144568731 : ℚ) / 144115188075855872⟩], ![⟨(-63587869445 : ℚ) / 1152921504606846976, (31793934677 : ℚ) / 576460752303423488⟩, ⟨(-5435860023 : ℚ) / 288230376151711744, (21743440099 : ℚ) / 1152921504606846976⟩, ⟨(-2306647919 : ℚ) / 144115188075855872, (4613295841 : ℚ) / 288230376151711744⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state78, box78⟩

end ABCFlow.Leg6Tangent.Q1
