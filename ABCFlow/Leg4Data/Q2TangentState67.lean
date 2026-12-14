/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-12558386059 : ℚ) / 1152921504606846976, (12558386171 : ℚ) / 1152921504606846976⟩, ⟨(-6607443593 : ℚ) / 576460752303423488, (6607443593 : ℚ) / 576460752303423488⟩, ⟨(-2805612801 : ℚ) / 288230376151711744, (11222451205 : ℚ) / 1152921504606846976⟩], ![⟨(-232516082697 : ℚ) / 1152921504606846976, (29064510373 : ℚ) / 144115188075855872⟩, ⟨(-14005686757 : ℚ) / 144115188075855872, (14005686757 : ℚ) / 144115188075855872⟩, ⟨(-23679236283 : ℚ) / 288230376151711744, (94716945131 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state67, box67⟩

end ABCFlow.Leg4Tangent.Q2
