/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-251483649415 : ℚ) / 1152921504606846976, (31435456371 : ℚ) / 144115188075855872⟩, ⟨(-34267153651 : ℚ) / 576460752303423488, (8566788411 : ℚ) / 144115188075855872⟩, ⟨(-11473737861 : ℚ) / 288230376151711744, (45894951455 : ℚ) / 1152921504606846976⟩], ![⟨(-2210462614701 : ℚ) / 1152921504606846976, (2210462614619 : ℚ) / 1152921504606846976⟩, ⟨(-71854316529 : ℚ) / 144115188075855872, (574834532243 : ℚ) / 1152921504606846976⟩, ⟨(-192261667585 : ℚ) / 576460752303423488, (96130833791 : ℚ) / 288230376151711744⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state87, box87⟩

end ABCFlow.Leg2Tangent.Q2
