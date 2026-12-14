/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1225534534603 : ℚ) / 576460752303423488, (1225534533961 : ℚ) / 576460752303423488⟩, ⟨(-192533707517 : ℚ) / 288230376151711744, (48133426879 : ℚ) / 72057594037927936⟩, ⟨(-258012297209 : ℚ) / 1152921504606846976, (64503074303 : ℚ) / 288230376151711744⟩], ![⟨(-18436227791499 : ℚ) / 1152921504606846976, (4609056947915 : ℚ) / 288230376151711744⟩, ⟨(-5676692766157 : ℚ) / 1152921504606846976, (5676692766153 : ℚ) / 1152921504606846976⟩, ⟨(-467893175633 : ℚ) / 288230376151711744, (1871572702531 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state122, box122⟩

end ABCFlow.Leg3Tangent.Q2
