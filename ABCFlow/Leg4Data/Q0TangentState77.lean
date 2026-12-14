/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-22558182615 : ℚ) / 576460752303423488, (45116364623 : ℚ) / 1152921504606846976⟩, ⟨(-9302863791 : ℚ) / 288230376151711744, (18605727575 : ℚ) / 576460752303423488⟩, ⟨(-20382392597 : ℚ) / 576460752303423488, (2547799075 : ℚ) / 72057594037927936⟩], ![⟨(-415429392805 : ℚ) / 1152921504606846976, (51928674065 : ℚ) / 144115188075855872⟩, ⟨(-305065902671 : ℚ) / 1152921504606846976, (38133237833 : ℚ) / 144115188075855872⟩, ⟨(-332361159243 : ℚ) / 1152921504606846976, (83090289805 : ℚ) / 288230376151711744⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state77, box77⟩

end ABCFlow.Leg4Tangent.Q0
