/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-434710966027 : ℚ) / 1152921504606846976, (217355485155 : ℚ) / 576460752303423488⟩, ⟨(-6080708885 : ℚ) / 288230376151711744, (12161417903 : ℚ) / 576460752303423488⟩, ⟨(-2686296875 : ℚ) / 1152921504606846976, (2686296875 : ℚ) / 1152921504606846976⟩], ![⟨(-7034915637295 : ℚ) / 1152921504606846976, (3517457819925 : ℚ) / 576460752303423488⟩, ⟨(-90070347739 : ℚ) / 288230376151711744, (360281391101 : ℚ) / 1152921504606846976⟩, ⟨(-4883887889 : ℚ) / 288230376151711744, (19535551557 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state116, box116⟩

end ABCFlow.Leg6Tangent.Q2
