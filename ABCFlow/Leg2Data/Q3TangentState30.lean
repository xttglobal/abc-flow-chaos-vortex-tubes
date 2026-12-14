/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-2172625 : ℚ) / 576460752303423488, (4345247 : ℚ) / 1152921504606846976⟩, ⟨(-2959665 : ℚ) / 1152921504606846976, (2959669 : ℚ) / 1152921504606846976⟩, ⟨(-733531 : ℚ) / 1152921504606846976, (733531 : ℚ) / 1152921504606846976⟩], ![⟨(-937096597 : ℚ) / 1152921504606846976, (234274145 : ℚ) / 288230376151711744⟩, ⟨(-151284827 : ℚ) / 288230376151711744, (605139297 : ℚ) / 1152921504606846976⟩, ⟨(-113328299 : ℚ) / 1152921504606846976, (113328299 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state30, box30⟩

end ABCFlow.Leg2Tangent.Q3
