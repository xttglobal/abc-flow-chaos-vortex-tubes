/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-4063317 : ℚ) / 1152921504606846976, (253957 : ℚ) / 72057594037927936⟩, ⟨(-722555 : ℚ) / 288230376151711744, (1445107 : ℚ) / 576460752303423488⟩, ⟨(-671655 : ℚ) / 1152921504606846976, (83957 : ℚ) / 144115188075855872⟩], ![⟨(-787264233 : ℚ) / 1152921504606846976, (196816067 : ℚ) / 288230376151711744⟩, ⟨(-134834465 : ℚ) / 288230376151711744, (67417235 : ℚ) / 144115188075855872⟩, ⟨(-24571061 : ℚ) / 288230376151711744, (24571061 : ℚ) / 288230376151711744⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state29, box29⟩

end ABCFlow.Leg8Tangent.Q0
