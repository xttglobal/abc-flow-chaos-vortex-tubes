/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-219937905747 : ℚ) / 576460752303423488, (439875812113 : ℚ) / 1152921504606846976⟩, ⟨(-254836797633 : ℚ) / 576460752303423488, (509673595285 : ℚ) / 1152921504606846976⟩, ⟨(-41075937333 : ℚ) / 144115188075855872, (328607498681 : ℚ) / 1152921504606846976⟩], ![⟨(-3498313857579 : ℚ) / 1152921504606846976, (1749156929113 : ℚ) / 576460752303423488⟩, ⟨(-1892011491171 : ℚ) / 576460752303423488, (3784022982341 : ℚ) / 1152921504606846976⟩, ⟨(-595863359705 : ℚ) / 288230376151711744, (2383453438827 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state114, box114⟩

end ABCFlow.Leg3Tangent.Q1
