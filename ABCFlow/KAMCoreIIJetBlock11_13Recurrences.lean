/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock11_13FastGates
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep11
open ScaledJetChecker KAMCoreIIPrecise

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position11.sinTable
      KAMCoreIIC0.Family.position11.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh00
        velocitiesh00 velocitiesh00_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh00
            velocitiesh00).mp h00_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position11.sinTable
      KAMCoreIIC0.Family.position11.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh01
        velocitiesh01 velocitiesh01_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh01
            velocitiesh01).mp h01_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position11.sinTable
      KAMCoreIIC0.Family.position11.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh11
        velocitiesh11 velocitiesh11_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh11
            velocitiesh11).mp h11_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position11.sinTable, KAMCoreIIC0.Family.position11.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedH00S_eq,← cachedH00C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin11), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos11), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk000
        velocitiesk000 velocitiesk000_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk000
            velocitiesk000).mp k000_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position11.sinTable, KAMCoreIIC0.Family.position11.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH00S_eq,← cachedH00C_eq,← cachedH01S_eq,← cachedH01C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin11), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos11), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk001
        velocitiesk001 velocitiesk001_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk001
            velocitiesk001).mp k001_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position11.sinTable, KAMCoreIIC0.Family.position11.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH01S_eq,← cachedH01C_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin11), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos11), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk011
        velocitiesk011 velocitiesk011_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk011
            velocitiesk011).mp k011_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position11.sinTable, KAMCoreIIC0.Family.position11.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin11), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos11), arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk111
        velocitiesk111 velocitiesk111_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk111
            velocitiesk111).mp k111_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

end ABCFlow.KAMCoreIIJetStep11

namespace ABCFlow.KAMCoreIIJetStep12
open ScaledJetChecker KAMCoreIIPrecise

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position12.sinTable
      KAMCoreIIC0.Family.position12.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh00
        velocitiesh00 velocitiesh00_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh00
            velocitiesh00).mp h00_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position12.sinTable
      KAMCoreIIC0.Family.position12.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh01
        velocitiesh01 velocitiesh01_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh01
            velocitiesh01).mp h01_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position12.sinTable
      KAMCoreIIC0.Family.position12.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh11
        velocitiesh11 velocitiesh11_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh11
            velocitiesh11).mp h11_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position12.sinTable, KAMCoreIIC0.Family.position12.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedH00S_eq,← cachedH00C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin12), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos12), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk000
        velocitiesk000 velocitiesk000_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk000
            velocitiesk000).mp k000_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position12.sinTable, KAMCoreIIC0.Family.position12.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH00S_eq,← cachedH00C_eq,← cachedH01S_eq,← cachedH01C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin12), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos12), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk001
        velocitiesk001 velocitiesk001_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk001
            velocitiesk001).mp k001_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position12.sinTable, KAMCoreIIC0.Family.position12.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH01S_eq,← cachedH01C_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin12), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos12), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk011
        velocitiesk011 velocitiesk011_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk011
            velocitiesk011).mp k011_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position12.sinTable, KAMCoreIIC0.Family.position12.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin12), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos12), arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk111
        velocitiesk111 velocitiesk111_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk111
            velocitiesk111).mp k111_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

end ABCFlow.KAMCoreIIJetStep12

namespace ABCFlow.KAMCoreIIJetStep13
open ScaledJetChecker KAMCoreIIPrecise

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position13.sinTable
      KAMCoreIIC0.Family.position13.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh00
        velocitiesh00 velocitiesh00_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh00
            velocitiesh00).mp h00_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position13.sinTable
      KAMCoreIIC0.Family.position13.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh01
        velocitiesh01 velocitiesh01_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh01
            velocitiesh01).mp h01_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position13.sinTable
      KAMCoreIIC0.Family.position13.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      ((ScaledHigherVelocityCache.Second.valid_iff 11 D integerh11
        velocitiesh11 velocitiesh11_matches).mp
          ((ScaledHigherVelocityCache.Second.validBool_iff 11 D integerh11
            velocitiesh11).mp h11_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position13.sinTable, KAMCoreIIC0.Family.position13.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedH00S_eq,← cachedH00C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin13), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos13), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk000
        velocitiesk000 velocitiesk000_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk000
            velocitiesk000).mp k000_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position13.sinTable, KAMCoreIIC0.Family.position13.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH00S_eq,← cachedH00C_eq,← cachedH01S_eq,← cachedH01C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin13), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos13), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk001
        velocitiesk001 velocitiesk001_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk001
            velocitiesk001).mp k001_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position13.sinTable, KAMCoreIIC0.Family.position13.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH01S_eq,← cachedH01C_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin13), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos13), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk011
        velocitiesk011 velocitiesk011_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk011
            velocitiesk011).mp k011_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position13.sinTable, KAMCoreIIC0.Family.position13.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin13), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos13), arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr
      ((ScaledHigherVelocityCache.Third.valid_iff 11 D integerk111
        velocitiesk111 velocitiesk111_matches).mp
          ((ScaledHigherVelocityCache.Third.validBool_iff 11 D integerk111
            velocitiesk111).mp k111_cached_bool))
  · intro j; fin_cases j <;> constructor <;> decide +kernel

end ABCFlow.KAMCoreIIJetStep13
