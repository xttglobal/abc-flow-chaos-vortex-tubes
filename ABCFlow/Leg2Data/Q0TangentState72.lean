/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-9386875143 : ℚ) / 576460752303423488, (18773750019 : ℚ) / 1152921504606846976⟩, ⟨(-28147294275 : ℚ) / 1152921504606846976, (3518411783 : ℚ) / 144115188075855872⟩, ⟨(-5416412447 : ℚ) / 288230376151711744, (10832824895 : ℚ) / 576460752303423488⟩], ![⟨(-208490823855 : ℚ) / 1152921504606846976, (52122706011 : ℚ) / 288230376151711744⟩, ⟨(-29733266993 : ℚ) / 144115188075855872, (118933067967 : ℚ) / 576460752303423488⟩, ⟨(-181883524185 : ℚ) / 1152921504606846976, (181883524191 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state72, box72⟩

end ABCFlow.Leg2Tangent.Q0
