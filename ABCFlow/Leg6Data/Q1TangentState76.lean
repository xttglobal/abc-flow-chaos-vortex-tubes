/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-1238367847 : ℚ) / 576460752303423488, (2476735679 : ℚ) / 1152921504606846976⟩, ⟨(-526403379 : ℚ) / 576460752303423488, (1052806759 : ℚ) / 1152921504606846976⟩, ⟨(-948300913 : ℚ) / 1152921504606846976, (948300901 : ℚ) / 1152921504606846976⟩], ![⟨(-7242186843 : ℚ) / 144115188075855872, (28968747325 : ℚ) / 576460752303423488⟩, ⟨(-8394082001 : ℚ) / 576460752303423488, (16788164011 : ℚ) / 1152921504606846976⟩, ⟨(-15143092433 : ℚ) / 1152921504606846976, (15143092443 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state76, box76⟩

end ABCFlow.Leg6Tangent.Q1
