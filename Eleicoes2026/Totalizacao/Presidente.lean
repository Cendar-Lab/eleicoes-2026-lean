import Eleicoes2026.Nucleo.Totalizacao
import Eleicoes2026.Dados.Presidente
import Eleicoes2026.Dados.Zonas.Presidente.AC
import Eleicoes2026.Dados.Zonas.Presidente.AL
import Eleicoes2026.Dados.Zonas.Presidente.AM
import Eleicoes2026.Dados.Zonas.Presidente.AP
import Eleicoes2026.Dados.Zonas.Presidente.BA
import Eleicoes2026.Dados.Zonas.Presidente.CE
import Eleicoes2026.Dados.Zonas.Presidente.DF
import Eleicoes2026.Dados.Zonas.Presidente.ES
import Eleicoes2026.Dados.Zonas.Presidente.GO
import Eleicoes2026.Dados.Zonas.Presidente.MA
import Eleicoes2026.Dados.Zonas.Presidente.MG
import Eleicoes2026.Dados.Zonas.Presidente.MS
import Eleicoes2026.Dados.Zonas.Presidente.MT
import Eleicoes2026.Dados.Zonas.Presidente.PA
import Eleicoes2026.Dados.Zonas.Presidente.PB
import Eleicoes2026.Dados.Zonas.Presidente.PE
import Eleicoes2026.Dados.Zonas.Presidente.PI
import Eleicoes2026.Dados.Zonas.Presidente.PR
import Eleicoes2026.Dados.Zonas.Presidente.RJ
import Eleicoes2026.Dados.Zonas.Presidente.RN
import Eleicoes2026.Dados.Zonas.Presidente.RO
import Eleicoes2026.Dados.Zonas.Presidente.RR
import Eleicoes2026.Dados.Zonas.Presidente.RS
import Eleicoes2026.Dados.Zonas.Presidente.SC
import Eleicoes2026.Dados.Zonas.Presidente.SE
import Eleicoes2026.Dados.Zonas.Presidente.SP
import Eleicoes2026.Dados.Zonas.Presidente.TO
import Eleicoes2026.Dados.Zonas.Presidente.ZZ

/-!
# Totalização da eleição presidencial de 2026

O kernel do Lean confere que, nos dois turnos, o total nacional de cada candidato usado em
`Eleicoes2026.Presidente` é a soma dos seus votos nominais válidos em cada município e zona das 27 unidades da
Federação e do exterior (`ZZ`), sem parcela repetida e sem candidato fora da lista.
-/

namespace Eleicoes2026.Totalizacao.Presidente

open Eleicoes2026.Dados

theorem turnos : ConfereTotalizacaoTurnos
    [Zonas.Presidente.AC.turno1, Zonas.Presidente.AL.turno1, Zonas.Presidente.AM.turno1, Zonas.Presidente.AP.turno1, Zonas.Presidente.BA.turno1, Zonas.Presidente.CE.turno1, Zonas.Presidente.DF.turno1, Zonas.Presidente.ES.turno1, Zonas.Presidente.GO.turno1, Zonas.Presidente.MA.turno1, Zonas.Presidente.MG.turno1, Zonas.Presidente.MS.turno1, Zonas.Presidente.MT.turno1, Zonas.Presidente.PA.turno1, Zonas.Presidente.PB.turno1, Zonas.Presidente.PE.turno1, Zonas.Presidente.PI.turno1, Zonas.Presidente.PR.turno1, Zonas.Presidente.RJ.turno1, Zonas.Presidente.RN.turno1, Zonas.Presidente.RO.turno1, Zonas.Presidente.RR.turno1, Zonas.Presidente.RS.turno1, Zonas.Presidente.SC.turno1, Zonas.Presidente.SE.turno1, Zonas.Presidente.SP.turno1, Zonas.Presidente.TO.turno1, Zonas.Presidente.ZZ.turno1]
    [Zonas.Presidente.AC.turno2, Zonas.Presidente.AL.turno2, Zonas.Presidente.AM.turno2, Zonas.Presidente.AP.turno2, Zonas.Presidente.BA.turno2, Zonas.Presidente.CE.turno2, Zonas.Presidente.DF.turno2, Zonas.Presidente.ES.turno2, Zonas.Presidente.GO.turno2, Zonas.Presidente.MA.turno2, Zonas.Presidente.MG.turno2, Zonas.Presidente.MS.turno2, Zonas.Presidente.MT.turno2, Zonas.Presidente.PA.turno2, Zonas.Presidente.PB.turno2, Zonas.Presidente.PE.turno2, Zonas.Presidente.PI.turno2, Zonas.Presidente.PR.turno2, Zonas.Presidente.RJ.turno2, Zonas.Presidente.RN.turno2, Zonas.Presidente.RO.turno2, Zonas.Presidente.RR.turno2, Zonas.Presidente.RS.turno2, Zonas.Presidente.SC.turno2, Zonas.Presidente.SE.turno2, Zonas.Presidente.SP.turno2, Zonas.Presidente.TO.turno2, Zonas.Presidente.ZZ.turno2]
    Presidente.turno1 Presidente.segundoTurno := by decide +kernel

end Eleicoes2026.Totalizacao.Presidente
