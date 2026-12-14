/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1655403077 : ℚ) / 1152921504606846976, (413850915 : ℚ) / 288230376151711744⟩, ⟨(-630803383 : ℚ) / 1152921504606846976, (315401693 : ℚ) / 576460752303423488⟩, ⟨(-255809689 : ℚ) / 576460752303423488, (31976211 : ℚ) / 72057594037927936⟩], ![⟨(-96079346147 : ℚ) / 1152921504606846976, (48039672375 : ℚ) / 576460752303423488⟩, ⟨(-2016908207 : ℚ) / 288230376151711744, (2016908203 : ℚ) / 288230376151711744⟩, ⟨(-6091838777 : ℚ) / 1152921504606846976, (6091838775 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state56, box56⟩

end ABCFlow.Leg3Tangent.Q3
