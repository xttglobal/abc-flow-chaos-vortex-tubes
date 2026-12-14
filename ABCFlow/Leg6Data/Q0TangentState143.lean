/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State143
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box143 : Fin 2 → JetChecker.Box := ![![⟨(-929584646793 : ℚ) / 1152921504606846976, (929584649427 : ℚ) / 1152921504606846976⟩, ⟨(-233992803263 : ℚ) / 1152921504606846976, (116996401689 : ℚ) / 576460752303423488⟩, ⟨(-51348628495 : ℚ) / 288230376151711744, (205394513991 : ℚ) / 1152921504606846976⟩], ![⟨(-10119013423711 : ℚ) / 1152921504606846976, (10119013423245 : ℚ) / 1152921504606846976⟩, ⟨(-392514367599 : ℚ) / 288230376151711744, (196257183799 : ℚ) / 144115188075855872⟩, ⟨(-1288501510149 : ℚ) / 1152921504606846976, (1288501510145 : ℚ) / 1152921504606846976⟩]]

def state143 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state143, box143⟩

end ABCFlow.Leg6Tangent.Q0
