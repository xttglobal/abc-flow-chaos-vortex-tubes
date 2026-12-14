/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2558231139093 : ℚ) / 1152921504606846976, (2558231137283 : ℚ) / 1152921504606846976⟩, ⟨(-1054171622135 : ℚ) / 1152921504606846976, (263542905535 : ℚ) / 288230376151711744⟩, ⟨(-363986519 : ℚ) / 1125899906842624, (372722195455 : ℚ) / 1152921504606846976⟩], ![⟨(-8758547283577 : ℚ) / 576460752303423488, (17517094568307 : ℚ) / 1152921504606846976⟩, ⟨(-6888866233 : ℚ) / 1125899906842624, (3527099511295 : ℚ) / 576460752303423488⟩, ⟨(-19158586095 : ℚ) / 9007199254740992, (1226149510077 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state122, box122⟩

end ABCFlow.Leg4Tangent.Q3
