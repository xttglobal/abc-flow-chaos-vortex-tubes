/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-894560561843 : ℚ) / 576460752303423488, (447280280845 : ℚ) / 288230376151711744⟩, ⟨(-814770177283 : ℚ) / 1152921504606846976, (814770177309 : ℚ) / 1152921504606846976⟩, ⟨(-71250416663 : ℚ) / 288230376151711744, (142500833339 : ℚ) / 576460752303423488⟩], ![⟨(-6724141320119 : ℚ) / 576460752303423488, (13448282641245 : ℚ) / 1152921504606846976⟩, ⟨(-1497695454581 : ℚ) / 288230376151711744, (2995390909153 : ℚ) / 576460752303423488⟩, ⟨(-32206909161 : ℚ) / 18014398509481984, (2061242186289 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state120, box120⟩

end ABCFlow.Leg3Tangent.Q0
