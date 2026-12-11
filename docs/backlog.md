# Бэклог: исходный список задач

> Это **стартовый набор** задач для импорта в GitHub. Скрипт [`scripts/github/bootstrap-board.sh`](../scripts/github/bootstrap-board.sh) превращает каждый блок ниже в issue на доске проекта.
> После импорта задачи живут **в GitHub Issues**, и этот файл больше не редактируется.
>
> Фазы 0–2 расписаны подробно. Фазы 3–12 пока лежат крупными задачами (`epic`): в начале каждой фазы ты сам разбиваешь epic на маленькие issues. Это тоже навык, которому стоит научиться.

<!-- issue -->
title: [0.1] Первый Pull Request: документация проекта
milestone: Фаза 0 · Фундамент
labels: type:docs,type:learning,size:S
---
## Зачем
Научиться главному циклу работы: ветка → коммит → push → Pull Request → merge. Дальше по нему пойдёт каждая задача.

## Изучить
- [Pro Git, глава 2–3](https://git-scm.com/book/ru/v2): коммиты, ветки, удалённые репозитории
- Что такое Pull Request и зачем он нужен, даже если ты работаешь один

## Шаги
- [ ] `git switch -c docs/initial-architecture`
- [ ] Посмотреть `git status` и `git diff`, понять каждое изменение
- [ ] `git add README.md docs/ scripts/` и коммит `docs: add vision, architecture, roadmap and workflow`
- [ ] `git push -u origin docs/initial-architecture`
- [ ] Открыть PR на GitHub, написать описание, в конце `Closes #<номер этой задачи>`
- [ ] Прочитать diff в PR целиком и смержить
- [ ] Локально: `git switch main && git pull`

## Готово, когда
Документация лежит в `main` на GitHub, а эта задача закрылась сама после merge.

## Самопроверка
- Что физически хранит коммит? Чем ветка отличается от коммита?
- Что делает `-u` в `git push -u`?
- Почему задача закрылась сама?

<!-- issue -->
title: [0.2] Защитить ветку main
milestone: Фаза 0 · Фундамент
labels: type:infra,size:S
---
## Зачем
В настоящих командах в `main` нельзя пушить напрямую: только через PR. Это защищает рабочую версию от случайных поломок.

## Изучить
- [GitHub Rulesets](https://docs.github.com/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets)

## Шаги
- [ ] Settings → Rules → Rulesets → новое правило для `main`
- [ ] Запретить прямой push, требовать Pull Request
- [ ] Запретить force push и удаление ветки
- [ ] Проверить: попробовать `git push` прямо в `main` и увидеть отказ

## Готово, когда
Прямой push в `main` отклоняется.

## Самопроверка
- Что такое force push, и почему он опасен для общей ветки?

<!-- issue -->
title: [0.3] Выбрать версию .NET (ADR-0002)
milestone: Фаза 0 · Фундамент
labels: type:decision,type:docs,size:S
---
## Зачем
От версии зависит, сколько лет проект будет получать обновления безопасности.

## Изучить
- [.NET support policy](https://dotnet.microsoft.com/platform/support/policy/dotnet-core): что такое LTS и STS, даты окончания поддержки .NET 10 и .NET 11

## Шаги
- [ ] Сравнить .NET 10 и .NET 11, записать даты в ADR-0002
- [ ] Выбрать версию, обосновать в разделе «Решение»
- [ ] Поменять статус ADR на `Accepted`
- [ ] Установить нужный SDK, если его нет (`dotnet --list-sdks`)
- [ ] PR `docs(adr): accept .NET version`

## Готово, когда
ADR-0002 в статусе `Accepted`, а нужный SDK установлен.

## Самопроверка
- Чем LTS отличается от STS? Что будет с приложением после окончания поддержки?

<!-- issue -->
title: [0.4] Решить судьбу React-шаблона (ADR-0004)
milestone: Фаза 0 · Фундамент
labels: type:decision,type:docs,size:S
---
## Зачем
В репозитории лежит шаблон React + Vite, который не входит в MVP. Лишний код путает и тебя, и CI.

## Шаги
- [ ] Написать ADR-0004 по шаблону: удалить или оставить под будущую веб-версию
- [ ] Если удаляем: отдельный коммит `chore: remove React template` (история в git останется)
- [ ] PR

## Готово, когда
Решение записано, а репозиторий соответствует решению.

## Самопроверка
- Если удалить папку, можно ли её потом вернуть? Как именно?

<!-- issue -->
title: [0.5] Шаблоны issue и Pull Request
milestone: Фаза 0 · Фундамент
labels: type:docs,size:S
---
## Зачем
Шаблон не даёт забыть важное: критерии готовности в задаче, чеклист в PR.

## Изучить
- [Шаблоны issue и PR на GitHub](https://docs.github.com/communities/using-templates-to-encourage-useful-issues-and-pull-requests)

## Шаги
- [ ] `.github/ISSUE_TEMPLATE/task.md`: разделы Зачем / Изучить / Шаги / Готово, когда / Самопроверка
- [ ] `.github/pull_request_template.md`: что сделано, `Closes #`, чеклист Definition of Done из `docs/04-workflow.md`
- [ ] Проверить: создать тестовый issue и увидеть шаблон

## Готово, когда
При создании issue и PR подставляется шаблон.

<!-- issue -->
title: [0.6] .editorconfig и .gitignore под .NET
milestone: Фаза 0 · Фундамент
labels: type:code,size:S
---
## Зачем
Чтобы в git не попадали сборки (`bin/`, `obj/`) и секреты, а код был отформатирован одинаково.

## Шаги
- [ ] `dotnet new gitignore` в корне, сравнить с текущим `.gitignore`, объединить
- [ ] `dotnet new editorconfig`, прочитать, что настраивает
- [ ] Убедиться, что `.env` и `appsettings.*.local.json` игнорируются
- [ ] PR `chore: add .NET gitignore and editorconfig`

## Готово, когда
`git status` после сборки .NET-проекта не показывает `bin/` и `obj/`.

## Самопроверка
- Что делать, если секрет уже попал в коммит? Хватит ли просто удалить файл?

<!-- issue -->
title: [0.7] Заметка: Git изнутри
milestone: Фаза 0 · Фундамент
labels: type:learning,size:M
---
## Зачем
Закрепить фазу 0: объяснить своими словами то, что делал руками.

## Шаги
- [ ] Создать `docs/learning/00-git.md` по шаблону из `docs/learning/README.md`
- [ ] Нарисовать (хоть в ASCII) граф коммитов и веток своего репозитория: `git log --oneline --graph --all`
- [ ] Ответить на все вопросы самопроверки фазы 0 из `docs/03-roadmap.md`

## Готово, когда
На все вопросы самопроверки есть ответы своими словами, без подглядывания.

<!-- issue -->
title: [1.1] HTTP на практике с curl
milestone: Фаза 1 · Первый сервис
labels: type:learning,size:M
---
## Зачем
Прежде чем писать свой API, надо увидеть, как выглядит HTTP «вживую».

## Изучить
- [MDN: обзор HTTP](https://developer.mozilla.org/ru/docs/Web/HTTP/Overview), методы, статус-коды, заголовки

## Шаги
- [ ] `curl -v https://httpbin.org/get`: разобрать каждую строку вывода (запрос, заголовки, ответ)
- [ ] Отправить `POST` с JSON-телом на `https://httpbin.org/post`
- [ ] Получить коды 404, 401 и 500 на `https://httpbin.org/status/...`
- [ ] Заметка `docs/learning/01-http.md`

## Готово, когда
Ты можешь объяснить каждую строку из `curl -v`.

## Самопроверка
- Чем `GET` отличается от `POST`? Что значат 2xx, 4xx и 5xx?
- Что такое заголовок `Content-Type`?

<!-- issue -->
title: [1.2] Solution и проект Library.Api
milestone: Фаза 1 · Первый сервис
labels: type:code,size:S
---
## Зачем
Заложить структуру репозитория из `docs/02-architecture.md`, раздел 9.

## Изучить
- [ASP.NET Core: обзор](https://learn.microsoft.com/aspnet/core/introduction-to-aspnet-core), что такое solution (`.sln`) и project (`.csproj`)

## Шаги
- [ ] `dotnet new sln -n Allegro` в корне
- [ ] `dotnet new webapi -n Library.Api -o src/services/Library/Library.Api`
- [ ] `dotnet sln add ...`
- [ ] Запустить `dotnet run`, открыть стандартный эндпоинт через `curl`
- [ ] Прочитать `Program.cs` построчно и записать, что делает каждая строка
- [ ] PR `feat(library): scaffold Library API project`

## Готово, когда
`dotnet build` в корне проходит, а API отвечает на `curl`.

## Самопроверка
- Что происходит в `Program.cs` между `CreateBuilder` и `app.Run()`?

<!-- issue -->
title: [1.3] Модель Score и CRUD в памяти
milestone: Фаза 1 · Первый сервис
labels: type:code,size:M
---
## Зачем
Первая настоящая функциональность: создать, получить, изменить и удалить ноту.

## Изучить
- C#: `record`, `class`, nullable reference types, `async/await`
- Dependency Injection в ASP.NET Core: `AddSingleton`, `AddScoped`, `AddTransient`

## Шаги
- [ ] `Score`: Id, Title, Composer, Instrument, CreatedAt
- [ ] Интерфейс `IScoreRepository` и реализация в памяти, регистрация через DI
- [ ] `GET /api/scores`, `GET /api/scores/{id}`, `POST`, `PUT`, `DELETE`
- [ ] Проверить все эндпоинты через `curl`
- [ ] PR `feat(library): add in-memory score CRUD`

## Готово, когда
Ноту можно создать, получить, изменить и удалить через `curl`.

## Самопроверка
- Почему репозиторий в памяти должен быть `Singleton`, а не `Scoped`? Что будет, если ошибиться?
- Зачем интерфейс `IScoreRepository`, если реализация пока одна?

<!-- issue -->
title: [1.4] Валидация и правильные статус-коды
milestone: Фаза 1 · Первый сервис
labels: type:code,size:S
---
## Зачем
API должен честно говорить клиенту, что пошло не так.

## Шаги
- [ ] Пустое название → `400 Bad Request` с понятным сообщением
- [ ] Нота не найдена → `404 Not Found`
- [ ] Успешное создание → `201 Created` и заголовок `Location`
- [ ] Ошибки в формате `ProblemDetails`
- [ ] PR `feat(library): validate input and return proper status codes`

## Готово, когда
Каждый эндпоинт возвращает правильный код в каждом сценарии.

## Самопроверка
- Чем 400 отличается от 422, а 401 от 403?

<!-- issue -->
title: [1.5] Тесты: xUnit и integration
milestone: Фаза 1 · Первый сервис
labels: type:code,size:M
---
## Зачем
Тесты будут запускаться в CI на каждый PR. Без них нельзя безопасно менять код.

## Изучить
- [Integration tests в ASP.NET Core](https://learn.microsoft.com/aspnet/core/test/integration-tests) (`WebApplicationFactory`)
- Разница между unit- и integration-тестами

## Шаги
- [ ] `dotnet new xunit -o tests/Library.Api.Tests`, добавить в solution
- [ ] Unit-тесты на репозиторий в памяти
- [ ] Integration-тест на каждый эндпоинт: успех и ошибка
- [ ] `dotnet test` зелёный
- [ ] PR `test(library): cover score endpoints`

## Готово, когда
`dotnet test` проходит, и на каждый эндпоинт есть хотя бы 2 теста.

## Самопроверка
- Что именно запускает `WebApplicationFactory`? Идёт ли запрос по настоящей сети?

<!-- issue -->
title: [1.6] Health check и OpenAPI
milestone: Фаза 1 · Первый сервис
labels: type:code,size:S
---
## Зачем
`/health` понадобится Docker и мониторингу, чтобы понимать, жив ли сервис. OpenAPI — это «паспорт» API, по которому будет работать iPad-приложение.

## Шаги
- [ ] `AddHealthChecks()` и `MapHealthChecks("/health")`
- [ ] OpenAPI-документ и UI для него в Development
- [ ] PR `feat(library): add health check and OpenAPI`

## Готово, когда
`curl /health` возвращает `Healthy`, а в браузере открывается описание API.

<!-- issue -->
title: [1.7] Описание сервиса и заметка по ASP.NET Core
milestone: Фаза 1 · Первый сервис
labels: type:docs,type:learning,size:M
---
## Шаги
- [ ] `docs/services/library.md` по шаблону `docs/services/TEMPLATE.md`
- [ ] Заметка `docs/learning/02-aspnet-core.md`: хост, DI, middleware, путь запроса до метода
- [ ] Ответить на вопросы самопроверки фазы 1 из `docs/03-roadmap.md`
- [ ] Поставить тег `v0.1.0`

## Готово, когда
Фаза 1 закрыта, на все вопросы есть ответы своими словами.

<!-- issue -->
title: [2.1] PostgreSQL локально и SQL руками
milestone: Фаза 2 · PostgreSQL
labels: type:learning,size:M
---
## Зачем
Понять базу данных без магии ORM: таблицы, запросы, индексы.

## Изучить
- [PostgreSQL Tutorial](https://www.postgresql.org/docs/current/tutorial.html), части 1–2

## Шаги
- [ ] `brew install postgresql@17`, запустить как сервис
- [ ] В `psql`: создать базу, таблицу `scores`, вставить, выбрать, обновить, удалить строки
- [ ] Создать индекс по `title`, сравнить `EXPLAIN` до и после
- [ ] Заметка `docs/learning/03-sql.md`

## Готово, когда
Ты пишешь `SELECT ... JOIN ... WHERE` без подсказок.

## Самопроверка
- Что такое первичный ключ? Что такое транзакция?

<!-- issue -->
title: [2.2] Схема library и отдельный пользователь БД
milestone: Фаза 2 · PostgreSQL
labels: type:infra,size:S
---
## Зачем
Принцип из архитектуры: каждый сервис владеет только своими данными. Он закрепляется правами доступа в самой БД.

## Шаги
- [ ] Создать роль `library_app` с паролем
- [ ] Создать схему `library`, владелец `library_app`
- [ ] Проверить: под `library_app` нельзя читать другие схемы
- [ ] Записать SQL в `deploy/postgres/init/01-library.sql`

## Готово, когда
Под пользователем `library_app` есть доступ только к схеме `library`.

## Самопроверка
- Что такое принцип минимальных прав, и зачем он сервису?

<!-- issue -->
title: [2.3] EF Core: DbContext и первая миграция
milestone: Фаза 2 · PostgreSQL
labels: type:code,size:M
---
## Изучить
- [EF Core: начало работы](https://learn.microsoft.com/ef/core/get-started/overview/first-app), провайдер Npgsql, миграции

## Шаги
- [ ] Пакеты `Npgsql.EntityFrameworkCore.PostgreSQL` и `Microsoft.EntityFrameworkCore.Design`
- [ ] `LibraryDbContext`, схема по умолчанию `library`
- [ ] `dotnet ef migrations add Initial`, прочитать сгенерированный код
- [ ] `dotnet ef database update`, посмотреть таблицы в `psql`
- [ ] PR `feat(library): add EF Core and initial migration`

## Готово, когда
Таблица создаётся миграцией, и её видно в `psql`.

## Самопроверка
- Что хранит таблица `__EFMigrationsHistory`? Как откатить миграцию?

<!-- issue -->
title: [2.4] Репозиторий нот на PostgreSQL
milestone: Фаза 2 · PostgreSQL
labels: type:code,size:M
---
## Шаги
- [ ] Реализация `IScoreRepository` на EF Core
- [ ] Строку подключения хранить в `dotnet user-secrets`, а не в `appsettings.json`
- [ ] Заменить регистрацию в DI, проверить через `curl`
- [ ] Перезапустить сервис: данные на месте
- [ ] Integration-тесты работают с базой (пока с локальной, Testcontainers будут в фазе 3)
- [ ] PR `feat(library): persist scores in PostgreSQL`

## Готово, когда
Данные переживают перезапуск, а секретов в репозитории нет.

## Самопроверка
- Почему благодаря интерфейсу `IScoreRepository` контроллеры не пришлось менять?
- Что такое проблема N+1?

<!-- issue -->
title: [2.5] Заметка: транзакции и индексы
milestone: Фаза 2 · PostgreSQL
labels: type:learning,size:S
---
## Шаги
- [ ] `docs/learning/04-postgres.md`
- [ ] Ответить на вопросы самопроверки фазы 2 из `docs/03-roadmap.md`

<!-- issue -->
title: [3] EPIC: Docker и Docker Compose
milestone: Фаза 3 · Docker
labels: epic,type:infra
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 3.

**В начале фазы разбей этот epic на 4–6 задач** по образцу фазы 1 и привяжи их к milestone.

Ориентир:
- [ ] Установить Docker (Docker Desktop или OrbStack)
- [ ] Multi-stage Dockerfile для Library.Api, non-root пользователь
- [ ] `deploy/compose/docker-compose.dev.yml`: api + postgres + volume
- [ ] Testcontainers в integration-тестах
- [ ] Заметка и самопроверка

<!-- issue -->
title: [4] EPIC: Nginx как reverse proxy
milestone: Фаза 4 · Nginx
labels: epic,type:infra
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 4. **В начале фазы разбей на задачи.**

- [ ] Nginx в Compose, API больше не публикует порт наружу
- [ ] Маршрут `/api/scores` → library
- [ ] Rate limit и `client_max_body_size`
- [ ] Свой формат access-лога
- [ ] Заметка и самопроверка

<!-- issue -->
title: [5] EPIC: CI на GitHub Actions
milestone: Фаза 5 · CI
labels: epic,type:ci
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 5. **В начале фазы разбей на задачи.**

- [ ] Workflow на PR: build, test, format
- [ ] hadolint и сборка образа
- [ ] Push образа в GHCR на merge
- [ ] Required status checks в ruleset для `main`
- [ ] Заметка и самопроверка

<!-- issue -->
title: [6] EPIC: Прод — VPS, DNS, TLS, CD
milestone: Фаза 6 · Прод: VPS, DNS, TLS, CD
labels: epic,type:infra
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 6. **В начале фазы разбей на задачи.**

- [ ] Домен и VPS
- [ ] Харденинг сервера, runbook `docs/runbooks/server-setup.md`
- [ ] DNS A-запись, разбор `dig +trace`
- [ ] Let's Encrypt, редирект на HTTPS
- [ ] `docker-compose.prod.yml`, секреты на сервере
- [ ] CD по SSH и runbook отката
- [ ] Заметка и самопроверка

<!-- issue -->
title: [7] EPIC: Files-сервис и MinIO
milestone: Фаза 7 · Files и MinIO
labels: epic,type:code
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 7. **В начале фазы разбей на задачи.**

<!-- issue -->
title: [8] EPIC: Identity и JWT
milestone: Фаза 8 · Identity
labels: epic,type:code
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 8. **В начале фазы разбей на задачи.**

<!-- issue -->
title: [9] EPIC: RabbitMQ и Processing
milestone: Фаза 9 · RabbitMQ и Processing
labels: epic,type:code
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 9. **В начале фазы разбей на задачи.**

<!-- issue -->
title: [10] EPIC: Наблюдаемость
milestone: Фаза 10 · Наблюдаемость
labels: epic,type:infra
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 10. **В начале фазы разбей на задачи.**

<!-- issue -->
title: [11] EPIC: iPad-приложение на .NET MAUI
milestone: Фаза 11 · iPad-приложение
labels: epic,type:code
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 11. **В начале фазы разбей на задачи.**

<!-- issue -->
title: [12] EPIC: Поиск и кеш
milestone: Фаза 12 · Поиск и кеш
labels: epic,type:code
---
Цель и теория — в `docs/03-roadmap.md`, Фаза 12. **В начале фазы разбей на задачи.**
