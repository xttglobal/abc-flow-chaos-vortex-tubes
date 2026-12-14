/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-234840861495 : ℚ) / 576460752303423488, (234840860723 : ℚ) / 576460752303423488⟩, ⟨(-45870354901 : ℚ) / 288230376151711744, (183481419595 : ℚ) / 1152921504606846976⟩, ⟨(-78010078697 : ℚ) / 1152921504606846976, (39005039351 : ℚ) / 576460752303423488⟩], ![⟨(-3998269836943 : ℚ) / 1152921504606846976, (1999134917933 : ℚ) / 576460752303423488⟩, ⟨(-673839537597 : ℚ) / 576460752303423488, (336919768795 : ℚ) / 288230376151711744⟩, ⟨(-540287312917 : ℚ) / 1152921504606846976, (540287312919 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state103, box103⟩

end ABCFlow.Leg2Tangent.Q1
