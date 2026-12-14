/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State176
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box176 : Fin 2 → JetChecker.Box := ![![⟨(-169211591015 : ℚ) / 72057594037927936, (2707385458195 : ℚ) / 1152921504606846976⟩, ⟨(-1155327303931 : ℚ) / 576460752303423488, (1155327303959 : ℚ) / 576460752303423488⟩, ⟨(-2529590351211 : ℚ) / 1152921504606846976, (2529590351247 : ℚ) / 1152921504606846976⟩], ![⟨(-18022187086523 : ℚ) / 1152921504606846976, (9011093542255 : ℚ) / 576460752303423488⟩, ⟨(-11734825663495 : ℚ) / 1152921504606846976, (2933706415867 : ℚ) / 288230376151711744⟩, ⟨(-777113657055 : ℚ) / 72057594037927936, (12433818512843 : ℚ) / 1152921504606846976⟩]]

def state176 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state176, box176⟩

end ABCFlow.Leg6Tangent.Q1
