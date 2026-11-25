// Quiz interativo da Trilha Datacenter. Ao escolher uma opção: marca a escolha
// de verde (certa) ou vermelho (errada), sempre destaca a opção certa em verde,
// e mostra o aviso de acerto/erro com a explicação. Uma resposta por pergunta.
(function () {
  "use strict";
  var perguntas = document.querySelectorAll(".quiz-q");
  perguntas.forEach(function (q) {
    var correta = Number(q.dataset.correta);
    var opcoes = q.querySelectorAll(".quiz-opcao");
    var feedback = q.querySelector(".quiz-feedback");
    var resultado = q.querySelector(".quiz-resultado");
    opcoes.forEach(function (btn) {
      btn.addEventListener("click", function () {
        if (q.classList.contains("respondida")) return;
        q.classList.add("respondida");
        var escolha = Number(btn.dataset.i);
        var acertou = escolha === correta;
        opcoes.forEach(function (b) {
          var i = Number(b.dataset.i);
          b.disabled = true;
          if (i === correta) {
            b.classList.add("certa");
          } else if (i === escolha) {
            b.classList.add("errada");
          }
        });
        if (resultado) {
          resultado.textContent = acertou ? "Você acertou." : "Você errou.";
          resultado.className = "quiz-resultado " + (acertou ? "ok" : "nao");
        }
        if (feedback) feedback.hidden = false;
      });
    });
  });
})();
