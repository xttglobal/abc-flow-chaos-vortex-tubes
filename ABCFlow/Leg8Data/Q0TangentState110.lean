/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-385702128371 : ℚ) / 1152921504606846976, (96425531993 : ℚ) / 288230376151711744⟩, ⟨(-98135191981 : ℚ) / 288230376151711744, (196270383965 : ℚ) / 576460752303423488⟩, ⟨(-355338860227 : ℚ) / 1152921504606846976, (44417357527 : ℚ) / 144115188075855872⟩], ![⟨(-1332257017917 : ℚ) / 576460752303423488, (1332257018995 : ℚ) / 576460752303423488⟩, ⟨(-2404386401527 : ℚ) / 1152921504606846976, (2404386401531 : ℚ) / 1152921504606846976⟩, ⟨(-2080006821937 : ℚ) / 1152921504606846976, (260000852743 : ℚ) / 144115188075855872⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state110, box110⟩

end ABCFlow.Leg8Tangent.Q0
