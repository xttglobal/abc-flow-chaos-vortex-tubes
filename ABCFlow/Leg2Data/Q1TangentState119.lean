/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1695981457309 : ℚ) / 1152921504606846976, (211997682091 : ℚ) / 144115188075855872⟩, ⟨(-225239873537 : ℚ) / 288230376151711744, (900959494165 : ℚ) / 1152921504606846976⟩, ⟨(-40602080349 : ℚ) / 144115188075855872, (162408321403 : ℚ) / 576460752303423488⟩], ![⟨(-5994382086561 : ℚ) / 576460752303423488, (749297760797 : ℚ) / 72057594037927936⟩, ⟨(-48615002849 : ℚ) / 9007199254740992, (3111360182331 : ℚ) / 576460752303423488⟩, ⟨(-551611095203 : ℚ) / 288230376151711744, (2206444380815 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state119, box119⟩

end ABCFlow.Leg2Tangent.Q1
