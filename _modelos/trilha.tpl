<!DOCTYPE html>
<!-- Página gerada por gerar.lua a partir de _modelos/trilha.tpl e de
     _dados/trilha-datacenter.json: não edite este .html, edite o modelo
     (ou o JSON do plano). -->
<html lang="pt-br">
    <head>
        <meta charset="utf-8">
        <title>${titulo} | Trilha Datacenter | Henrique Prado</title>
        <meta name="description" content="Trilha Datacenter de Henrique Prado: ${titulo} (${trilha}).">
        <meta name="author" content="Henrique Prado">
        ${cabeca()}
    </head>
    <body class="trilha">
        ${controles()}

        <!-- Cena do parallax: o fundo de datacenter fica numa camada atrás,
             rolando na metade da velocidade do conteúdo (só CSS). -->
        <div class="cena">
        <div class="fundo" aria-hidden="true"></div>
        <div class="pagina">
            ${topo()}

            <main class="abas">
                <article class="nota-conteudo">
                    <p class="trilha"><a href="../index.html#projetos">Projetos</a> / <a href="index.html">Trilha Datacenter</a> / ${trilha}</p>
                    <h1>${titulo}</h1>
                    <div class="cartao nota-corpo">
${body}
                    </div>
${nav}
                </article>
            </main>

            ${rodape()}
        </div>
        </div>
        <script src="${raiz}trilha.js" defer></script>
    </body>
</html>
