/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-306609418567 : ℚ) / 288230376151711744, (613218836665 : ℚ) / 576460752303423488⟩, ⟨(-776132508223 : ℚ) / 1152921504606846976, (388066254109 : ℚ) / 576460752303423488⟩, ⟨(-149663283071 : ℚ) / 576460752303423488, (149663283073 : ℚ) / 576460752303423488⟩], ![⟨(-9309153400563 : ℚ) / 1152921504606846976, (9309153400679 : ℚ) / 1152921504606846976⟩, ⟨(-1432938689723 : ℚ) / 288230376151711744, (5731754758885 : ℚ) / 1152921504606846976⟩, ⟨(-271606548149 : ℚ) / 144115188075855872, (271606548149 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state118, box118⟩

end ABCFlow.Leg3Tangent.Q2
