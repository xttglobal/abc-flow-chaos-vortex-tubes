/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State160
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box160 : Fin 2 → JetChecker.Box := ![![⟨(-4147197860639 : ℚ) / 1152921504606846976, (2073598928353 : ℚ) / 576460752303423488⟩, ⟨(-435412824375 : ℚ) / 1152921504606846976, (108853206095 : ℚ) / 288230376151711744⟩, ⟨(-136823836807 : ℚ) / 576460752303423488, (273647673619 : ℚ) / 1152921504606846976⟩], ![⟨(-10487911967185 : ℚ) / 288230376151711744, (41951647867859 : ℚ) / 1152921504606846976⟩, ⟨(-1250842500287 : ℚ) / 576460752303423488, (1250842500281 : ℚ) / 576460752303423488⟩, ⟨(-1449785517713 : ℚ) / 1152921504606846976, (90611594857 : ℚ) / 72057594037927936⟩]]

def state160 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state160, box160⟩

end ABCFlow.Leg6Tangent.Q3
