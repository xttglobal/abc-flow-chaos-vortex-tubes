/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-71951135407 : ℚ) / 288230376151711744, (287804540051 : ℚ) / 1152921504606846976⟩, ⟨(-112324268843 : ℚ) / 576460752303423488, (224648537675 : ℚ) / 1152921504606846976⟩, ⟨(-84729499413 : ℚ) / 576460752303423488, (169458998829 : ℚ) / 1152921504606846976⟩], ![⟨(-2544226521517 : ℚ) / 1152921504606846976, (1272113260843 : ℚ) / 576460752303423488⟩, ⟨(-1729115039397 : ℚ) / 1152921504606846976, (864557519695 : ℚ) / 576460752303423488⟩, ⟨(-154252553471 : ℚ) / 144115188075855872, (154252553471 : ℚ) / 144115188075855872⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state108, box108⟩

end ABCFlow.Leg3Tangent.Q2
