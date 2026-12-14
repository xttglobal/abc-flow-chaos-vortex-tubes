/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State183
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box183 : Fin 2 → JetChecker.Box := ![![⟨(-730841900303 : ℚ) / 72057594037927936, (11693470403661 : ℚ) / 1152921504606846976⟩, ⟨(-2915290092729 : ℚ) / 1152921504606846976, (728822523177 : ℚ) / 288230376151711744⟩, ⟨(-1003270785505 : ℚ) / 576460752303423488, (2006541571033 : ℚ) / 1152921504606846976⟩], ![⟨(-64480594210171 : ℚ) / 1152921504606846976, (8060074276239 : ℚ) / 144115188075855872⟩, ⟨(-14600247778667 : ℚ) / 1152921504606846976, (7300123889331 : ℚ) / 576460752303423488⟩, ⟨(-9881893107543 : ℚ) / 1152921504606846976, (617618319221 : ℚ) / 72057594037927936⟩]]

def state183 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state183, box183⟩

end ABCFlow.Leg6Tangent.Q3
