/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-49835 : ℚ) / 1152921504606846976, (12459 : ℚ) / 288230376151711744⟩, ⟨(-23373 : ℚ) / 576460752303423488, (23373 : ℚ) / 576460752303423488⟩, ⟨(-10265 : ℚ) / 288230376151711744, (20531 : ℚ) / 576460752303423488⟩], ![⟨(-828757 : ℚ) / 72057594037927936, (13260111 : ℚ) / 1152921504606846976⟩, ⟨(-1563607 : ℚ) / 144115188075855872, (12508855 : ℚ) / 1152921504606846976⟩, ⟨(-1375565 : ℚ) / 144115188075855872, (2751131 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state7, box7⟩

end ABCFlow.Leg3Tangent.Q0
