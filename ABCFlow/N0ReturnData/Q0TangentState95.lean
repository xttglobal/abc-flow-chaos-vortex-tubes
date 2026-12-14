/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-339520117363 : ℚ) / 576460752303423488, (663125229 : ℚ) / 1125899906842624⟩, ⟨(-78050462735 : ℚ) / 1152921504606846976, (78050462741 : ℚ) / 1152921504606846976⟩, ⟨(-58081769779 : ℚ) / 1152921504606846976, (58081769773 : ℚ) / 1152921504606846976⟩], ![⟨(-2726859056819 : ℚ) / 576460752303423488, (5453718114575 : ℚ) / 1152921504606846976⟩, ⟨(-73630173613 : ℚ) / 144115188075855872, (589041388905 : ℚ) / 1152921504606846976⟩, ⟨(-54018935533 : ℚ) / 144115188075855872, (108037871067 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state95, box95⟩

end ABCFlow.N0ReturnTangent.Q0
