/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-466881540795 : ℚ) / 1152921504606846976, (466881538851 : ℚ) / 1152921504606846976⟩, ⟨(-66422820615 : ℚ) / 288230376151711744, (265691282443 : ℚ) / 1152921504606846976⟩, ⟨(-132175323809 : ℚ) / 1152921504606846976, (132175323819 : ℚ) / 1152921504606846976⟩], ![⟨(-1915413280033 : ℚ) / 576460752303423488, (1915413279535 : ℚ) / 576460752303423488⟩, ⟨(-116245440187 : ℚ) / 72057594037927936, (464981760761 : ℚ) / 288230376151711744⟩, ⟨(-218144142619 : ℚ) / 288230376151711744, (436288285227 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state107, box107⟩

end ABCFlow.Leg4Tangent.Q0
