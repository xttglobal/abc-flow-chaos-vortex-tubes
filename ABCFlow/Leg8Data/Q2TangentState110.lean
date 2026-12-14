/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-97478945089 : ℚ) / 288230376151711744, (389915779457 : ℚ) / 1152921504606846976⟩, ⟨(-396127798479 : ℚ) / 1152921504606846976, (198063899245 : ℚ) / 576460752303423488⟩, ⟨(-358549869947 : ℚ) / 1152921504606846976, (179274934969 : ℚ) / 576460752303423488⟩], ![⟨(-2701264073867 : ℚ) / 1152921504606846976, (675316018385 : ℚ) / 288230376151711744⟩, ⟨(-2434636401963 : ℚ) / 1152921504606846976, (2434636401977 : ℚ) / 1152921504606846976⟩, ⟨(-2106238538241 : ℚ) / 1152921504606846976, (263279817279 : ℚ) / 144115188075855872⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state110, box110⟩

end ABCFlow.Leg8Tangent.Q2
