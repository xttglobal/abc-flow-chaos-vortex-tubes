/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-601832645 : ℚ) / 1152921504606846976, (601832703 : ℚ) / 1152921504606846976⟩, ⟨(-148665861 : ℚ) / 1152921504606846976, (148665857 : ℚ) / 1152921504606846976⟩, ⟨(-16267263 : ℚ) / 144115188075855872, (16267263 : ℚ) / 144115188075855872⟩], ![⟨(-42852974877 : ℚ) / 1152921504606846976, (21426487633 : ℚ) / 576460752303423488⟩, ⟨(-2614456135 : ℚ) / 1152921504606846976, (653614035 : ℚ) / 288230376151711744⟩, ⟨(-1745719837 : ℚ) / 1152921504606846976, (872859919 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state51, box51⟩

end ABCFlow.Leg8Tangent.Q1
