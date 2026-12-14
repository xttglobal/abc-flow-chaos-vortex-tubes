/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-149343610959 : ℚ) / 288230376151711744, (298687219877 : ℚ) / 576460752303423488⟩, ⟨(-76345464443 : ℚ) / 1152921504606846976, (76345464435 : ℚ) / 1152921504606846976⟩, ⟨(-3348633865 : ℚ) / 72057594037927936, (53578141841 : ℚ) / 1152921504606846976⟩], ![⟨(-1384459805379 : ℚ) / 288230376151711744, (1384459805489 : ℚ) / 288230376151711744⟩, ⟨(-319939547427 : ℚ) / 576460752303423488, (639879094849 : ℚ) / 1152921504606846976⟩, ⟨(-108780379061 : ℚ) / 288230376151711744, (435121516245 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state98, box98⟩

end ABCFlow.Leg3Tangent.Q2
