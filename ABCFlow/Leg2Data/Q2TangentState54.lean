/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1080266271 : ℚ) / 1152921504606846976, (270066813 : ℚ) / 288230376151711744⟩, ⟨(-85395963 : ℚ) / 288230376151711744, (341583855 : ℚ) / 1152921504606846976⟩, ⟨(-35843983 : ℚ) / 144115188075855872, (286751865 : ℚ) / 1152921504606846976⟩], ![⟨(-34976618815 : ℚ) / 576460752303423488, (4372077349 : ℚ) / 72057594037927936⟩, ⟨(-4772496143 : ℚ) / 1152921504606846976, (4772496141 : ℚ) / 1152921504606846976⟩, ⟨(-3511189381 : ℚ) / 1152921504606846976, (877797345 : ℚ) / 288230376151711744⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state54, box54⟩

end ABCFlow.Leg2Tangent.Q2
