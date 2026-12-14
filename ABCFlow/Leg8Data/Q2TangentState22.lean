/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-1036087 : ℚ) / 1152921504606846976, (1036085 : ℚ) / 1152921504606846976⟩, ⟨(-839429 : ℚ) / 1152921504606846976, (839423 : ℚ) / 1152921504606846976⟩, ⟨(-165597 : ℚ) / 1152921504606846976, (165597 : ℚ) / 1152921504606846976⟩], ![⟨(-222096201 : ℚ) / 1152921504606846976, (111048107 : ℚ) / 576460752303423488⟩, ⟨(-180130145 : ℚ) / 1152921504606846976, (180130133 : ℚ) / 1152921504606846976⟩, ⟨(-4154271 : ℚ) / 144115188075855872, (16617085 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state22, box22⟩

end ABCFlow.Leg8Tangent.Q2
