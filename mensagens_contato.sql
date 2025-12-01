-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01/12/2025 às 22:11
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `portfolio_db`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens_contato`
--

CREATE TABLE `mensagens_contato` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `assunto` varchar(200) NOT NULL,
  `mensagem` text NOT NULL,
  `data_envio` datetime DEFAULT current_timestamp(),
  `lida` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mensagens_contato`
--

INSERT INTO `mensagens_contato` (`id`, `nome`, `email`, `assunto`, `mensagem`, `data_envio`, `lida`) VALUES
(1, 'Maria Silva', 'maria.silva@empresa.com', 'Proposta de estágio', 'Olá João! Gostei muito do seu portfólio. Temos uma vaga de estágio em desenvolvimento web que pode ser do seu interesse. Podemos conversar?', '2024-03-01 10:30:00', 1),
(2, 'Carlos Santos', 'carlos@techsolutions.com', 'Freelance em site', 'Estou precisando de um desenvolvedor para criar um site simples para minha loja. Vi seus projetos e gostei do seu trabalho.', '2024-03-02 14:15:00', 1),
(3, 'Ana Oliveira', 'ana.oliveira@universidade.edu.br', 'Convite para palestra', 'Sou professora da faculdade e gostaria de convidá-lo para uma palestra sobre desenvolvimento web para nossos alunos do 2º ano.', '2024-03-03 09:45:00', 1),
(4, 'Roberto Costa', 'roberto@startupx.com', 'Oportunidade de emprego', 'Estamos procurando um desenvolvedor júnior. Seu portfólio chamou nossa atenção. Tem interesse em uma entrevista?', '2024-03-04 16:20:00', 0),
(5, 'Fernanda Lima', 'fernanda@agenciaweb.com.br', 'Parceria em projeto', 'Temos um projeto de e-commerce que precisa de um desenvolvedor front-end. Gostaria de discutir uma possível parceria.', '2024-03-05 11:10:00', 1),
(6, 'Ricardo Alves', 'ricardo.alves@consultoria.com', 'Dúvida sobre tecnologia', 'Vi que você trabalha com PHP e MySQL. Qual sua experiência com frameworks como Laravel?', '2024-03-06 13:25:00', 1),
(7, 'Juliana Souza', 'juliana@recrutamento.com', 'Processo seletivo', 'Seu currículo foi selecionado para nossa vaga de desenvolvedor trainee. Podemos agendar uma entrevista?', '2024-03-07 15:40:00', 0),
(8, 'Lucas Pereira', 'lucas@inovatech.com', 'Projeto acadêmico', 'Estou desenvolvendo meu TCC sobre desenvolvimento web e gostaria de algumas dicas baseadas na sua experiência.', '2024-03-08 10:05:00', 1),
(9, 'Patrícia Santos', 'patricia@editora.com.br', 'Site institucional', 'Precisamos reformular nosso site institucional. Você tem disponibilidade para orçar esse projeto?', '2024-03-09 14:50:00', 1),
(10, 'Marcelo Ferreira', 'marcelo@estudio.com', 'Colaboração', 'Sou designer e preciso de um desenvolvedor para parceria em alguns projetos. Se interessar, podemos conversar!', '2024-03-10 17:30:00', 1),
(11, 'Amanda Costa', 'amanda@ong.org', 'Voluntariado', 'Precisamos de ajuda para desenvolver um site para nossa ONG. Seria possível você nos ajudar como voluntário?', '2024-03-11 09:15:00', 0),
(12, 'Bruno Silva', 'bruno@faculdade.edu', 'Monitoria', 'Vi que você é estudante de TI. Tem interesse em ser monitor da disciplina de programação web no próximo semestre?', '2024-03-12 11:45:00', 1),
(13, 'Tatiana Martins', 'tatiana@empresax.com', 'Curso de programação', 'Oferecemos cursos de programação e gostaríamos de saber se tem interesse em ministrar algumas aulas como instrutor.', '2024-03-13 14:20:00', 1),
(14, 'Diego Oliveira', 'diego@devcommunity.com', 'Participação em evento', 'Estamos organizando um meetup de desenvolvedores e gostaríamos que você participasse como palestrante.', '2024-03-14 16:10:00', 1),
(15, 'Camila Rodrigues', 'camila@revistati.com.br', 'Entrevista', 'Escrevo para uma revista de TI e gostaria de entrevistá-lo sobre sua trajetória como estudante desenvolvedor.', '2024-03-15 10:35:00', 1),
(16, 'Gustavo Almeida', 'gustavo@consultor.com', 'Mentoria', 'Preciso de um mentor para me ajudar nos primeiros passos na carreira de desenvolvimento. Você poderia me orientar?', '2024-03-16 13:55:00', 0),
(17, 'Letícia Fernandes', 'leticia@empresay.com', 'Teste técnico', 'Gostamos do seu portfólio e gostaríamos que você fizesse um teste técnico para nossa vaga de desenvolvedor júnior.', '2024-03-17 15:25:00', 1),
(18, 'Rafael Lima', 'rafael@colegio.com.br', 'Workshop para alunos', 'Sou coordenador de uma escola técnica e gostaria que você ministrasse um workshop de HTML/CSS para nossos alunos.', '2024-03-18 09:40:00', 1),
(19, 'Vanessa Castro', 'vanessa@recursoshumanos.com', 'Banco de talentos', 'Gostaríamos de incluir seu perfil em nosso banco de talentos para futuras oportunidades na empresa.', '2024-03-19 12:15:00', 0),
(20, 'Paulo Barbosa', 'paulo@investidor.com', 'Startup', 'Estou montando uma startup de tecnologia e preciso de um co-fundador desenvolvedor. Tem interesse em conversar?', '2024-03-20 14:45:00', 1),
(21, 'kamilie', 'kamilie@gmail.com', 'seu portfolio', 'topppp', '2025-12-01 18:11:17', 0);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `mensagens_contato`
--
ALTER TABLE `mensagens_contato`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `mensagens_contato`
--
ALTER TABLE `mensagens_contato`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
