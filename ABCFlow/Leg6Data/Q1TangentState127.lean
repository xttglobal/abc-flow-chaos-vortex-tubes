/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-671724243439 : ℚ) / 1152921504606846976, (335862123965 : ℚ) / 576460752303423488⟩, ⟨(-15741651031 : ℚ) / 288230376151711744, (31483302129 : ℚ) / 576460752303423488⟩, ⟨(-10220759539 : ℚ) / 288230376151711744, (40883038157 : ℚ) / 1152921504606846976⟩], ![⟨(-654930804903 : ℚ) / 72057594037927936, (5239446437007 : ℚ) / 576460752303423488⟩, ⟨(-545051057577 : ℚ) / 1152921504606846976, (272525528745 : ℚ) / 576460752303423488⟩, ⟨(-260175765601 : ℚ) / 1152921504606846976, (260175765599 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state127, box127⟩

end ABCFlow.Leg6Tangent.Q1
