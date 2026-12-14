/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-36844417209 : ℚ) / 288230376151711744, (9211104333 : ℚ) / 72057594037927936⟩, ⟨(-56007835059 : ℚ) / 1152921504606846976, (28003917535 : ℚ) / 576460752303423488⟩, ⟨(-26023424975 : ℚ) / 576460752303423488, (26023424969 : ℚ) / 576460752303423488⟩], ![⟨(-1392036125151 : ℚ) / 1152921504606846976, (1392036123907 : ℚ) / 1152921504606846976⟩, ⟨(-502348516821 : ℚ) / 1152921504606846976, (15698391151 : ℚ) / 36028797018963968⟩, ⟨(-466293399421 : ℚ) / 1152921504606846976, (466293399397 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state84, box84⟩

end ABCFlow.Leg3Tangent.Q3
