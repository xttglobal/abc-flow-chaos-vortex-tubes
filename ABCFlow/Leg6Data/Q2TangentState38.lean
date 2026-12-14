/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-43302535 : ℚ) / 576460752303423488, (21651267 : ℚ) / 288230376151711744⟩, ⟨(-66933265 : ℚ) / 1152921504606846976, (66933257 : ℚ) / 1152921504606846976⟩, ⟨(-44066951 : ℚ) / 1152921504606846976, (44066947 : ℚ) / 1152921504606846976⟩], ![⟨(-304039263 : ℚ) / 144115188075855872, (608078527 : ℚ) / 288230376151711744⟩, ⟨(-245024127 : ℚ) / 144115188075855872, (980096505 : ℚ) / 576460752303423488⟩, ⟨(-1357185423 : ℚ) / 1152921504606846976, (678592711 : ℚ) / 576460752303423488⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state38, box38⟩

end ABCFlow.Leg6Tangent.Q2
