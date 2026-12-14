/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-5413873989 : ℚ) / 1152921504606846976, (2706936987 : ℚ) / 576460752303423488⟩, ⟨(-1256068093 : ℚ) / 288230376151711744, (2512136207 : ℚ) / 576460752303423488⟩, ⟨(-1166243913 : ℚ) / 1152921504606846976, (1166243899 : ℚ) / 1152921504606846976⟩], ![⟨(-50624963873 : ℚ) / 576460752303423488, (50624963827 : ℚ) / 576460752303423488⟩, ⟨(-80251619307 : ℚ) / 1152921504606846976, (5015726205 : ℚ) / 72057594037927936⟩, ⟨(-9329526845 : ℚ) / 576460752303423488, (2332381713 : ℚ) / 144115188075855872⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state86, box86⟩

end ABCFlow.Leg6Tangent.Q1
