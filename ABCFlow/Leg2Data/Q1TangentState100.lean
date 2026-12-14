/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-299157322747 : ℚ) / 576460752303423488, (74789330431 : ℚ) / 144115188075855872⟩, ⟨(-27052650693 : ℚ) / 288230376151711744, (27052650691 : ℚ) / 288230376151711744⟩, ⟨(-61203376659 : ℚ) / 1152921504606846976, (7650422083 : ℚ) / 144115188075855872⟩], ![⟨(-1287474911779 : ℚ) / 288230376151711744, (643737455711 : ℚ) / 144115188075855872⟩, ⟨(-820554890969 : ℚ) / 1152921504606846976, (820554890961 : ℚ) / 1152921504606846976⟩, ⟨(-441462249701 : ℚ) / 1152921504606846976, (441462249703 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state100, box100⟩

end ABCFlow.Leg2Tangent.Q1
