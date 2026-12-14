/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-210455448951 : ℚ) / 288230376151711744, (841821795545 : ℚ) / 1152921504606846976⟩, ⟨(-315886486963 : ℚ) / 576460752303423488, (631772973925 : ℚ) / 1152921504606846976⟩, ⟨(-303249758041 : ℚ) / 1152921504606846976, (303249758049 : ℚ) / 1152921504606846976⟩], ![⟨(-1513483638009 : ℚ) / 288230376151711744, (3026967276109 : ℚ) / 576460752303423488⟩, ⟨(-1091947418637 : ℚ) / 288230376151711744, (545973709319 : ℚ) / 144115188075855872⟩, ⟨(-1028769336527 : ℚ) / 576460752303423488, (2057538673077 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state116, box116⟩

end ABCFlow.Leg2Tangent.Q0
