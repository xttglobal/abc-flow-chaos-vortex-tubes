/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-9209372981 : ℚ) / 288230376151711744, (18418745645 : ℚ) / 576460752303423488⟩, ⟨(-37134418761 : ℚ) / 1152921504606846976, (37134418745 : ℚ) / 1152921504606846976⟩, ⟨(-17536324243 : ℚ) / 576460752303423488, (35072648491 : ℚ) / 1152921504606846976⟩], ![⟨(-349955095053 : ℚ) / 1152921504606846976, (349955094759 : ℚ) / 1152921504606846976⟩, ⟨(-38081418163 : ℚ) / 144115188075855872, (19040709081 : ℚ) / 72057594037927936⟩, ⟨(-286028742807 : ℚ) / 1152921504606846976, (71507185697 : ℚ) / 288230376151711744⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state76, box76⟩

end ABCFlow.Leg4Tangent.Q0
