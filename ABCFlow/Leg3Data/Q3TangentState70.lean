/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-6480507485 : ℚ) / 576460752303423488, (3240253863 : ℚ) / 288230376151711744⟩, ⟨(-20210522715 : ℚ) / 1152921504606846976, (20210522721 : ℚ) / 1152921504606846976⟩, ⟨(-8281494621 : ℚ) / 576460752303423488, (16562989237 : ℚ) / 1152921504606846976⟩], ![⟨(-183298675799 : ℚ) / 1152921504606846976, (91649337323 : ℚ) / 576460752303423488⟩, ⟨(-91745475401 : ℚ) / 576460752303423488, (1433523053 : ℚ) / 9007199254740992⟩, ⟨(-37340955811 : ℚ) / 288230376151711744, (74681911619 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state70, box70⟩

end ABCFlow.Leg3Tangent.Q3
