/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-11439817 : ℚ) / 576460752303423488, (178747 : ℚ) / 9007199254740992⟩, ⟨(-8056629 : ℚ) / 1152921504606846976, (4028305 : ℚ) / 576460752303423488⟩, ⟨(-3478291 : ℚ) / 1152921504606846976, (869573 : ℚ) / 288230376151711744⟩], ![⟨(-1898269729 : ℚ) / 576460752303423488, (3796539475 : ℚ) / 1152921504606846976⟩, ⟨(-1030476491 : ℚ) / 1152921504606846976, (257619123 : ℚ) / 288230376151711744⟩, ⟨(-68733783 : ℚ) / 288230376151711744, (68733783 : ℚ) / 288230376151711744⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state37, box37⟩

end ABCFlow.Leg2Tangent.Q0
