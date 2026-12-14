/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-562167744587 : ℚ) / 1152921504606846976, (35135484225 : ℚ) / 72057594037927936⟩, ⟨(-67344512985 : ℚ) / 576460752303423488, (33672256489 : ℚ) / 288230376151711744⟩, ⟨(-31747098755 : ℚ) / 576460752303423488, (63494197513 : ℚ) / 1152921504606846976⟩], ![⟨(-4827354820827 : ℚ) / 1152921504606846976, (2413677410331 : ℚ) / 576460752303423488⟩, ⟨(-504972948459 : ℚ) / 576460752303423488, (252486474231 : ℚ) / 288230376151711744⟩, ⟨(-225318020655 : ℚ) / 576460752303423488, (225318020655 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state101, box101⟩

end ABCFlow.Leg2Tangent.Q2
