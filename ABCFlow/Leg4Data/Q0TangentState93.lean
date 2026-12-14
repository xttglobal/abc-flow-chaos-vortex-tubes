/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-513379303211 : ℚ) / 1152921504606846976, (513379300713 : ℚ) / 1152921504606846976⟩, ⟨(-40691745261 : ℚ) / 576460752303423488, (40691745253 : ℚ) / 576460752303423488⟩, ⟨(-12171441645 : ℚ) / 288230376151711744, (24342883295 : ℚ) / 576460752303423488⟩], ![⟨(-4377111129859 : ℚ) / 1152921504606846976, (4377111128583 : ℚ) / 1152921504606846976⟩, ⟨(-82417604623 : ℚ) / 144115188075855872, (659340837021 : ℚ) / 1152921504606846976⟩, ⟨(-98130853783 : ℚ) / 288230376151711744, (392523415105 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state93, box93⟩

end ABCFlow.Leg4Tangent.Q0
