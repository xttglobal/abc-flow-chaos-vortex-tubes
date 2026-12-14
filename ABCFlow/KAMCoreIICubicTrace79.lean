/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace71
import ABCFlow.KAMCoreIICubicObservable72
import ABCFlow.KAMCoreIICubicObservable73
import ABCFlow.KAMCoreIICubicObservable74
import ABCFlow.KAMCoreIICubicObservable75
import ABCFlow.KAMCoreIICubicObservable76
import ABCFlow.KAMCoreIICubicObservable77
import ABCFlow.KAMCoreIICubicObservable78
import ABCFlow.KAMCoreIICubicObservable79
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace79
open FramedCubicObservable
def bound72_k000 : RationalInterval := ⟨(1331055619464527835776774289669529/1267650600228229401496703205376),(1331055829089270221862234199563723/1267650600228229401496703205376)⟩
def bound72_k001 : RationalInterval := ⟨(-5713960165044889944555119105126063/1267650600228229401496703205376),(-5713959269725977971373748488890503/1267650600228229401496703205376)⟩
def bound72_k011 : RationalInterval := ⟨(1216794268573545911739134394430907/158456325028528675187087900672),(9734355410056082112315655056284837/1267650600228229401496703205376)⟩
def bound72_k111 : RationalInterval := ⟨(-7393110642120781212205639529299347/1267650600228229401496703205376),(-3696554965136399814850072541452419/633825300114114700748351602688)⟩
def bound73_k000 : RationalInterval := ⟨(1480079668895356141872057628147097/1267650600228229401496703205376),(1480079918797632652326601159220683/1267650600228229401496703205376)⟩
def bound73_k001 : RationalInterval := ⟨(-6240456245376964134968412169154223/1267650600228229401496703205376),(-6240455210455121000879758366861447/1267650600228229401496703205376)⟩
def bound73_k011 : RationalInterval := ⟨(1292810439463138049751227178874299/158456325028528675187087900672),(10342484952655106863778013619707045/1267650600228229401496703205376)⟩
def bound73_k111 : RationalInterval := ⟨(-7658055467996538738607262719180179/1267650600228229401496703205376),(-3829027334423520950895564598597763/633825300114114700748351602688)⟩
def bound74_k000 : RationalInterval := ⟨(1605909081261318928716366638398873/1267650600228229401496703205376),(1605909376615397465198347958754763/1267650600228229401496703205376)⟩
def bound74_k001 : RationalInterval := ⟨(-6680978196177078276050331726884527/1267650600228229401496703205376),(-6680977006037517892598788768786567/1267650600228229401496703205376)⟩
def bound74_k011 : RationalInterval := ⟨(1350895795970053258057034756715963/158456325028528675187087900672),(10807167986451191462180723594648741/1267650600228229401496703205376)⟩
def bound74_k111 : RationalInterval := ⟨(-7817812346006554916072501566930323/1267650600228229401496703205376),(-3908905728689984208268781328586883/633825300114114700748351602688)⟩
def bound75_k000 : RationalInterval := ⟨(1701037453607766786068461675789721/1267650600228229401496703205376),(1701037798718491379004688614694347/1267650600228229401496703205376)⟩
def bound75_k001 : RationalInterval := ⟨(-7011615963077175528502321992281775/1267650600228229401496703205376),(-7011614602891501118780540521408647/1267650600228229401496703205376)⟩
def bound75_k011 : RationalInterval := ⟨(1388072149227736949916644087100859/158456325028528675187087900672),(11104579006939770949023988531092645/1267650600228229401496703205376)⟩
def bound75_k111 : RationalInterval := ⟨(-7864543632469938106209806515600787/1267650600228229401496703205376),(-3932271327427552060336939578218627/633825300114114700748351602688)⟩
def bound76_k000 : RationalInterval := ⟨(1760226410815651349162008643288473/1267650600228229401496703205376),(1760226808566502892925802231504331/1267650600228229401496703205376)⟩
def bound76_k001 : RationalInterval := ⟨(-7216137333154686052045240572685999/1267650600228229401496703205376),(-7216135792939411348740178210842759/1267650600228229401496703205376)⟩
def bound76_k011 : RationalInterval := ⟨(1402716052365341046457337570325947/158456325028528675187087900672),(11221730435773398540992108338109605/1267650600228229401496703205376)⟩
def bound76_k111 : RationalInterval := ⟨(-7797241283707442349784876289260947/1267650600228229401496703205376),(-3898620107192226514091872539170947/633825300114114700748351602688)⟩
def bound77_k000 : RationalInterval := ⟨(1780999449457188582341177665830297/1267650600228229401496703205376),(1780999901024496346847417693511115/1267650600228229401496703205376)⟩
def bound77_k001 : RationalInterval := ⟨(-7287477353105954978290740465872559/1267650600228229401496703205376),(-7287475628750409837859969944643719/1267650600228229401496703205376)⟩
def bound77_k011 : RationalInterval := ⟨(1394684126007235264005982814664123/158456325028528675187087900672),(11157475231273752820574416378289317/1267650600228229401496703205376)⟩
def bound77_k111 : RationalInterval := ⟨(-7621601890803195063367697999756691/1267650600228229401496703205376),(-3810800364757236953257069020240003/633825300114114700748351602688)⟩
def bound78_k000 : RationalInterval := ⟨(1763716067237836607737442001927577/1267650600228229401496703205376),(1763716573043747413583943916723659/1267650600228229401496703205376)⟩
def bound78_k001 : RationalInterval := ⟨(-7227865138274022548461507507498671/1267650600228229401496703205376),(-7227863228446007325253321752963207/1267650600228229401496703205376)⟩
def bound78_k011 : RationalInterval := ⟨(1365238298627467081117575456421307/158456325028528675187087900672),(10921908817801353678621842195111077/1267650600228229401496703205376)⟩
def bound78_k111 : RationalInterval := ⟨(-7349095468729633285087309767540115/1267650600228229401496703205376),(-3674547108468636919974779274188931/633825300114114700748351602688)⟩
def bound79_k000 : RationalInterval := ⟨(1711264201847761889476172302695833/1267650600228229401496703205376),(1711264763395303761652239694962123/1267650600228229401496703205376)⟩
def bound79_k001 : RationalInterval := ⟨(-7047724505114516044672517117161135/1267650600228229401496703205376),(-7047722401941333914595172118030471/1267650600228229401496703205376)⟩
def bound79_k011 : RationalInterval := ⟨(1316804621241239636238687980418491/158456325028528675187087900672),(10534439612958306672618095991872677/1267650600228229401496703205376)⟩
def bound79_k111 : RationalInterval := ⟨(-6995460733203957020454968408046995/1267650600228229401496703205376),(-3497729693521633049709987034880131/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state80.MemAt ξ (coverFlow (5/1) y) ∧
    KAMCoreIIJetStep79.output.Mem KAMCoreIIC0.Family.state80.remainderFrame (SourceJet3.actual (5/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable79.weight_k000 KAMCoreIIJetStep79.context.step.inverse)
      (SourceJet3.actual (5/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound79_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable79.weight_k001 KAMCoreIIJetStep79.context.step.inverse)
      (SourceJet3.actual (5/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound79_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable79.weight_k011 KAMCoreIIJetStep79.context.step.inverse)
      (SourceJet3.actual (5/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound79_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable79.weight_k111 KAMCoreIIJetStep79.context.step.inverse)
      (SourceJet3.actual (5/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound79_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace71.actual_bounds hy
  have ht72 : (KAMCoreIIJetStep72.context.step.position.time : ℝ)+(9/2)=(73/16) := by
    change (((1/16) : ℚ) : ℝ)+(9/2)=(73/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable72.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht72] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace71.bound71_k000.add KAMCoreIICubicObservable72.increment_k000 = bound72_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable72.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht72] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace71.bound71_k001.add KAMCoreIICubicObservable72.increment_k001 = bound72_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable72.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht72] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace71.bound71_k011.add KAMCoreIICubicObservable72.increment_k011 = bound72_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable72.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht72] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace71.bound71_k111.add KAMCoreIICubicObservable72.increment_k111 = bound72_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep72.certificate.sound KAMCoreIIJetStep72.context_accepted KAMCoreIIJetStep72.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep72.certificate.context = KAMCoreIIJetStep72.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht72] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht73 : (KAMCoreIIJetStep73.context.step.position.time : ℝ)+(73/16)=(37/8) := by
    change (((1/16) : ℚ) : ℝ)+(73/16)=(37/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable73.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht73] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound72_k000.add KAMCoreIICubicObservable73.increment_k000 = bound73_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable73.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht73] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound72_k001.add KAMCoreIICubicObservable73.increment_k001 = bound73_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable73.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht73] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound72_k011.add KAMCoreIICubicObservable73.increment_k011 = bound73_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable73.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht73] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound72_k111.add KAMCoreIICubicObservable73.increment_k111 = bound73_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep73.certificate.sound KAMCoreIIJetStep73.context_accepted KAMCoreIIJetStep73.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep73.certificate.context = KAMCoreIIJetStep73.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht73] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht74 : (KAMCoreIIJetStep74.context.step.position.time : ℝ)+(37/8)=(75/16) := by
    change (((1/16) : ℚ) : ℝ)+(37/8)=(75/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable74.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht74] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound73_k000.add KAMCoreIICubicObservable74.increment_k000 = bound74_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable74.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht74] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound73_k001.add KAMCoreIICubicObservable74.increment_k001 = bound74_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable74.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht74] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound73_k011.add KAMCoreIICubicObservable74.increment_k011 = bound74_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable74.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht74] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound73_k111.add KAMCoreIICubicObservable74.increment_k111 = bound74_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep74.certificate.sound KAMCoreIIJetStep74.context_accepted KAMCoreIIJetStep74.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep74.certificate.context = KAMCoreIIJetStep74.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht74] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht75 : (KAMCoreIIJetStep75.context.step.position.time : ℝ)+(75/16)=(19/4) := by
    change (((1/16) : ℚ) : ℝ)+(75/16)=(19/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable75.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht75] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound74_k000.add KAMCoreIICubicObservable75.increment_k000 = bound75_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable75.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht75] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound74_k001.add KAMCoreIICubicObservable75.increment_k001 = bound75_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable75.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht75] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound74_k011.add KAMCoreIICubicObservable75.increment_k011 = bound75_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable75.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht75] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound74_k111.add KAMCoreIICubicObservable75.increment_k111 = bound75_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep75.certificate.sound KAMCoreIIJetStep75.context_accepted KAMCoreIIJetStep75.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep75.certificate.context = KAMCoreIIJetStep75.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht75] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht76 : (KAMCoreIIJetStep76.context.step.position.time : ℝ)+(19/4)=(77/16) := by
    change (((1/16) : ℚ) : ℝ)+(19/4)=(77/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable76.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht76] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound75_k000.add KAMCoreIICubicObservable76.increment_k000 = bound76_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable76.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht76] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound75_k001.add KAMCoreIICubicObservable76.increment_k001 = bound76_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable76.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht76] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound75_k011.add KAMCoreIICubicObservable76.increment_k011 = bound76_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable76.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht76] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound75_k111.add KAMCoreIICubicObservable76.increment_k111 = bound76_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep76.certificate.sound KAMCoreIIJetStep76.context_accepted KAMCoreIIJetStep76.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep76.certificate.context = KAMCoreIIJetStep76.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht76] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht77 : (KAMCoreIIJetStep77.context.step.position.time : ℝ)+(77/16)=(39/8) := by
    change (((1/16) : ℚ) : ℝ)+(77/16)=(39/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable77.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht77] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound76_k000.add KAMCoreIICubicObservable77.increment_k000 = bound77_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable77.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht77] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound76_k001.add KAMCoreIICubicObservable77.increment_k001 = bound77_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable77.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht77] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound76_k011.add KAMCoreIICubicObservable77.increment_k011 = bound77_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable77.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht77] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound76_k111.add KAMCoreIICubicObservable77.increment_k111 = bound77_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep77.certificate.sound KAMCoreIIJetStep77.context_accepted KAMCoreIIJetStep77.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep77.certificate.context = KAMCoreIIJetStep77.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht77] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht78 : (KAMCoreIIJetStep78.context.step.position.time : ℝ)+(39/8)=(79/16) := by
    change (((1/16) : ℚ) : ℝ)+(39/8)=(79/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable78.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht78] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound77_k000.add KAMCoreIICubicObservable78.increment_k000 = bound78_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable78.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht78] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound77_k001.add KAMCoreIICubicObservable78.increment_k001 = bound78_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable78.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht78] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound77_k011.add KAMCoreIICubicObservable78.increment_k011 = bound78_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable78.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht78] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound77_k111.add KAMCoreIICubicObservable78.increment_k111 = bound78_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep78.certificate.sound KAMCoreIIJetStep78.context_accepted KAMCoreIIJetStep78.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep78.certificate.context = KAMCoreIIJetStep78.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht78] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht79 : (KAMCoreIIJetStep79.context.step.position.time : ℝ)+(79/16)=(5/1) := by
    change (((1/16) : ℚ) : ℝ)+(79/16)=(5/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable79.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht79] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound78_k000.add KAMCoreIICubicObservable79.increment_k000 = bound79_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable79.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht79] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound78_k001.add KAMCoreIICubicObservable79.increment_k001 = bound79_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable79.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht79] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound78_k011.add KAMCoreIICubicObservable79.increment_k011 = bound79_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable79.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht79] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound78_k111.add KAMCoreIICubicObservable79.increment_k111 = bound79_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep79.certificate.sound KAMCoreIIJetStep79.context_accepted KAMCoreIIJetStep79.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep79.certificate.context = KAMCoreIIJetStep79.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht79] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace79
