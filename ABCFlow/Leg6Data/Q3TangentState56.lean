/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-551543329 : ℚ) / 576460752303423488, (1103086559 : ℚ) / 1152921504606846976⟩, ⟨(-70678037 : ℚ) / 1152921504606846976, (70678037 : ℚ) / 1152921504606846976⟩, ⟨(-80810603 : ℚ) / 1152921504606846976, (40405299 : ℚ) / 576460752303423488⟩], ![⟨(-33355247027 : ℚ) / 1152921504606846976, (8338811763 : ℚ) / 288230376151711744⟩, ⟨(-2089336783 : ℚ) / 1152921504606846976, (130583549 : ℚ) / 72057594037927936⟩, ⟨(-609158315 : ℚ) / 288230376151711744, (152289579 : ℚ) / 72057594037927936⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state56, box56⟩

end ABCFlow.Leg6Tangent.Q3
