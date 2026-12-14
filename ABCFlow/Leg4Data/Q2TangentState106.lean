/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-259904081981 : ℚ) / 576460752303423488, (16244005129 : ℚ) / 36028797018963968⟩, ⟨(-249542895481 : ℚ) / 1152921504606846976, (249542895475 : ℚ) / 1152921504606846976⟩, ⟨(-113619287695 : ℚ) / 1152921504606846976, (113619287697 : ℚ) / 1152921504606846976⟩], ![⟨(-4298757665121 : ℚ) / 1152921504606846976, (2149378832751 : ℚ) / 576460752303423488⟩, ⟨(-881046250527 : ℚ) / 576460752303423488, (110130781317 : ℚ) / 72057594037927936⟩, ⟨(-94532110809 : ℚ) / 144115188075855872, (378128443233 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state106, box106⟩

end ABCFlow.Leg4Tangent.Q2
