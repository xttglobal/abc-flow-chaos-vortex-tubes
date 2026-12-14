/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-6391 : ℚ) / 72057594037927936, (102259 : ℚ) / 1152921504606846976⟩, ⟨(-10923 : ℚ) / 144115188075855872, (21845 : ℚ) / 288230376151711744⟩, ⟨(-65175 : ℚ) / 1152921504606846976, (32587 : ℚ) / 576460752303423488⟩], ![⟨(-14645105 : ℚ) / 576460752303423488, (7322553 : ℚ) / 288230376151711744⟩, ⟨(-25138145 : ℚ) / 1152921504606846976, (25138145 : ℚ) / 1152921504606846976⟩, ⟨(-18801319 : ℚ) / 1152921504606846976, (18801321 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state10, box10⟩

end ABCFlow.Leg4Tangent.Q3
