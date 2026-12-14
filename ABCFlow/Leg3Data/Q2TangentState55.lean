/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-319543573 : ℚ) / 288230376151711744, (639086527 : ℚ) / 576460752303423488⟩, ⟨(-439566729 : ℚ) / 1152921504606846976, (439566719 : ℚ) / 1152921504606846976⟩, ⟨(-357767705 : ℚ) / 1152921504606846976, (357767705 : ℚ) / 1152921504606846976⟩], ![⟨(-81974814963 : ℚ) / 1152921504606846976, (40987407557 : ℚ) / 576460752303423488⟩, ⟨(-753863329 : ℚ) / 144115188075855872, (6030906625 : ℚ) / 1152921504606846976⟩, ⟨(-4441035963 : ℚ) / 1152921504606846976, (1110258991 : ℚ) / 288230376151711744⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state55, box55⟩

end ABCFlow.Leg3Tangent.Q2
