# Verificação estática

Base local do Obsidian em `9439493`. Os comandos foram aplicados a Library.lua, Library.d.luau, Example.lua e aos dois gerenciadores. Os valores indicam o último ciclo de cada etapa. Nenhum teste executou o Roblox.

| Etapa | StyLua com diferenças | Selene erros / avisos | luau-compile | luau-analyze diagnósticos |
| --- | ---: | ---: | --- | ---: |
| Original | 5 | 14 / 381 | OK | 2084 |
| 1 | 5 | 14 / 381 | OK | 2088 |
| 2 | 5 | 14 / 381 | OK | 2083 |
| 3 | 5 | 14 / 381 | OK | 2083 |
| 4 | 5 | 14 / 381 | OK | 2084 |
| 5 | 5 | 14 / 381 | OK | 2083 |
| 6 | 5 | 14 / 381 | OK | 2099 |
| 7 | 5 | 14 / 381 | OK | 2096 |

- StyLua 2.7.0 com `--check` ainda sugere formatação nos cinco arquivos. Foram formatados trechos novos sem reformatação global do original.
- Selene 0.33.0 com o padrão UNC do repositório. A comparação de mensagens sem posições não encontrou diagnósticos adicionais no final. Há globais legadas ausentes no padrão.
- `luau-compile --null` concluiu. O analisador independente não possui os tipos do Roblox nem as funções de arquivo opcionais. A diferença final por mensagem, ignorando posições, contém apenas referências a tipos e globais não reconhecidos. Persistem limites de inferência e diagnósticos herdados em UpdateDrag. O erro interno visto em ciclos intermediários não apareceu na rodada final.
- A verificação de nomes de métodos passou em cada etapa. Ao final foram comparadas as linhas de assinatura de 382 declarações com receptor ou qualificador em Library.lua e outras 46 nos dois gerenciadores. As 360 declarações com self nos tipos continuam presentes. Não é uma prova de compatibilidade em execução.
- A licença e o SaveManager foram preservados. As 18 paletas originais continuam disponíveis, contando o antigo Default sob o nome Obsidian.

## Contraste mínimo calculado

Cálculo sRGB por luminância relativa, com razão (L maior + 0,05) / (L menor + 0,05). Foram comparados texto primário, secundário e destaque com fundo, elemento e seleção, além de texto escuro sobre destaque. O teste considera cores sólidas dos tokens. Transparências, imagens, conteúdo de usuário, estados desativados e composição renderizada ficam fora desta medição.

| Tema | Menor razão |
| --- | ---: |
| Default | 4,99 |
| Slate | 6,49 |
| Lichen | 6,28 |
| Copper | 6,47 |
| Fjord | 6,49 |
| Oxblood | 6,63 |
| Sand | 6,19 |
| Ink | 6,50 |
| Ash | 6,44 |

## Limites

Parte das medidas de layout, opacidades e cálculos de posicionamento continua nos componentes originais. Nem todos os controles têm tratamento individual de foco, hover, vazio e desativado. O exemplo inclui uma linha comentada para vídeo, que requer um asset permitido. Não houve publicação nem configuração de um proprietário para o pacote Wally. Consulte [TESTAR.md](TESTAR.md) para a validação de cliente.

## 0.2.0 • Studio, cliente desktop

- O painel foi executado no Play com gráficos de FPS e tempo de quadro. O teste incluiu série vazia, valor único, série constante, histórico circular, NaN, troca de abas, slider, dropdown, Unload e reabertura.
- O teste sintético usou 12 lotes de 20 pares de chamadas Push. Mediana das médias de tempo Luau por par com os.clock em torno dos lotes, 220 µs no primeiro protótipo e 73 µs após ajustes. O custo de renderização e a GPU ficam fora dessa medida. Nenhuma instância foi adicionada ou removida nos gráficos durante as 240 atualizações. O código de medição não integra o exemplo distribuído.
- A biblioteca compilou. Selene manteve os diagnósticos anteriores. O analisador independente ainda relata ambiente incompleto, limite de complexidade e um erro interno de tipo. O novo exemplo passou em StyLua, Selene e luau-compile. A importação do XML e o dispositivo móvel não foram testados.
