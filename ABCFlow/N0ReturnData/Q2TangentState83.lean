/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-19851391925 : ℚ) / 144115188075855872, (39702783563 : ℚ) / 288230376151711744⟩, ⟨(-63981893679 : ℚ) / 1152921504606846976, (63981893675 : ℚ) / 1152921504606846976⟩, ⟨(-65988006717 : ℚ) / 1152921504606846976, (65988006715 : ℚ) / 1152921504606846976⟩], ![⟨(-1294598161563 : ℚ) / 1152921504606846976, (323649540497 : ℚ) / 288230376151711744⟩, ⟨(-496356469595 : ℚ) / 1152921504606846976, (496356469591 : ℚ) / 1152921504606846976⟩, ⟨(-255645599767 : ℚ) / 576460752303423488, (255645599771 : ℚ) / 576460752303423488⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state83, box83⟩

end ABCFlow.N0ReturnTangent.Q2
