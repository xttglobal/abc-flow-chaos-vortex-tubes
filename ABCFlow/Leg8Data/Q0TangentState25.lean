/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-904849 : ℚ) / 576460752303423488, (1809695 : ℚ) / 1152921504606846976⟩, ⟨(-715231 : ℚ) / 576460752303423488, (178807 : ℚ) / 144115188075855872⟩, ⟨(-277145 : ℚ) / 1152921504606846976, (34643 : ℚ) / 144115188075855872⟩], ![⟨(-94512103 : ℚ) / 288230376151711744, (23628027 : ℚ) / 72057594037927936⟩, ⟨(-297642971 : ℚ) / 1152921504606846976, (148821493 : ℚ) / 576460752303423488⟩, ⟨(-12869435 : ℚ) / 288230376151711744, (12869435 : ℚ) / 288230376151711744⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state25, box25⟩

end ABCFlow.Leg8Tangent.Q0
