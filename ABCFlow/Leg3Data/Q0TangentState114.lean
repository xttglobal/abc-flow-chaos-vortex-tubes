/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-438236299935 : ℚ) / 1152921504606846976, (438236299699 : ℚ) / 1152921504606846976⟩, ⟨(-63389791629 : ℚ) / 144115188075855872, (507118333031 : ℚ) / 1152921504606846976⟩, ⟨(-81576942433 : ℚ) / 288230376151711744, (163153884881 : ℚ) / 576460752303423488⟩], ![⟨(-869949508273 : ℚ) / 288230376151711744, (108743688561 : ℚ) / 36028797018963968⟩, ⟨(-3758844720547 : ℚ) / 1152921504606846976, (3758844720539 : ℚ) / 1152921504606846976⟩, ⟨(-2362784278213 : ℚ) / 1152921504606846976, (2362784278197 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state114, box114⟩

end ABCFlow.Leg3Tangent.Q0
