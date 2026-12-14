/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-542363619617 : ℚ) / 1152921504606846976, (542363620203 : ℚ) / 1152921504606846976⟩, ⟨(-22727745417 : ℚ) / 288230376151711744, (90910981675 : ℚ) / 1152921504606846976⟩, ⟨(-52943211519 : ℚ) / 1152921504606846976, (52943211515 : ℚ) / 1152921504606846976⟩], ![⟨(-4087347297613 : ℚ) / 1152921504606846976, (4087347298571 : ℚ) / 1152921504606846976⟩, ⟨(-655830595783 : ℚ) / 1152921504606846976, (655830595777 : ℚ) / 1152921504606846976⟩, ⟨(-380398877685 : ℚ) / 1152921504606846976, (380398877689 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state91, box91⟩

end ABCFlow.Leg8Tangent.Q3
