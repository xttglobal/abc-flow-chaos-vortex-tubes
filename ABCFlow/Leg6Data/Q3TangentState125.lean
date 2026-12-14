/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-386205796455 : ℚ) / 576460752303423488, (193102897729 : ℚ) / 288230376151711744⟩, ⟨(-24471611199 : ℚ) / 576460752303423488, (24471611197 : ℚ) / 576460752303423488⟩, ⟨(-8374055245 : ℚ) / 288230376151711744, (33496220979 : ℚ) / 1152921504606846976⟩], ![⟨(-380533624301 : ℚ) / 36028797018963968, (6088537988553 : ℚ) / 576460752303423488⟩, ⟨(-453948685751 : ℚ) / 1152921504606846976, (14185896429 : ℚ) / 36028797018963968⟩, ⟨(-54105372729 : ℚ) / 288230376151711744, (54105372729 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state125, box125⟩

end ABCFlow.Leg6Tangent.Q3
