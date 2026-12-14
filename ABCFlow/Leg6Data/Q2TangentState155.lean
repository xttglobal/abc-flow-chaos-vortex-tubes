/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State155
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box155 : Fin 2 → JetChecker.Box := ![![⟨(-1943865314755 : ℚ) / 576460752303423488, (1943865320829 : ℚ) / 576460752303423488⟩, ⟨(-155255961041 : ℚ) / 576460752303423488, (155255961069 : ℚ) / 576460752303423488⟩, ⟨(-189153109695 : ℚ) / 1152921504606846976, (189153109691 : ℚ) / 1152921504606846976⟩], ![⟨(-39946350632675 : ℚ) / 1152921504606846976, (4993293830003 : ℚ) / 144115188075855872⟩, ⟨(-963639766555 : ℚ) / 576460752303423488, (963639766573 : ℚ) / 576460752303423488⟩, ⟨(-1105109201037 : ℚ) / 1152921504606846976, (69069325065 : ℚ) / 72057594037927936⟩]]

def state155 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state155, box155⟩

end ABCFlow.Leg6Tangent.Q2
