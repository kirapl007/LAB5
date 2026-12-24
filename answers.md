# Ответы

## Часть A

**A1.** `ON DELETE RESTRICT` запрещает удалять родителя, пока есть зависимые записи. `ON DELETE CASCADE` удаляет зависимые записи вместе с родителем. RESTRICT уместен для категорий расходов (нельзя удалить категорию с расходами). CASCADE уместен для комментариев к посту: удалили пост — удалились комментарии.

**A2.** `COUNT(*)` считает все строки. `COUNT(born_year)` считает только строки, где `born_year IS NOT NULL`. У "Unknown Author" `born_year` NULL, поэтому `COUNT(born_year)` вернёт 5, а `COUNT(*)` — 6.

**A3.** `WHERE` фильтрует строки до группировки, `HAVING` — после. Полностью заменить одно другим нельзя: `WHERE` не умеет работать с агрегатами, `HAVING` не умеет фильтровать отдельные строки до группировки без подзапроса.

**A4.** `AVG` по пустому набору возвращает `NULL`, а не 0, потому что среднее не определено: нет значений, которые можно усреднить.

**A5.** Псевдонимы нужны, чтобы различать одноимённые столбцы из разных таблиц и обращаться к ним как `a.id`, `b.id`.

**A6.** `INNER JOIN` возвращает только строки с совпадением в обеих таблицах. `LEFT JOIN` возвращает все строки левой таблицы, а для несовпадающих подставляет NULL справа. Автор без книг при INNER JOIN пропадёт, при LEFT JOIN останется с количеством 0.

**A7.** Первичный ключ ищет по конкретному id. Индекс нужен для поиска/сортировки по другим столбцам (например, `author_id` или `year`), чтобы база не сканировала всю таблицу.

## Часть C3

**Запрос 6:** при `born_year > 1850` возвращаются Chekhov и Bulgakov. При `born_year < 1850` вернутся Tolstoy, Dostoevsky, Pushkin. "Unknown Author" не попадёт в результат ни в одном случае, потому что у него `born_year IS NULL`, а сравнение с NULL даёт NULL (не true).

## Часть D

**D1.** `INSERT INTO books (title, author_id) VALUES (NULL, 1);`
Ошибка: `null value in column "title" of relation "books" violates not-null constraint`.
Нарушено ограничение NOT NULL на столбце `title`.

**D2.** `INSERT INTO books (title, author_id, year) VALUES ('Test', 1, 3000);`
Ошибка: `new row for relation "books" violates check constraint "books_year_check"`.
Нарушено CHECK-ограничение на `year` (допустимо 1000–2100).

**D3.** `INSERT INTO authors (name) VALUES ('Leo Tolstoy');`
Ошибка: `duplicate key value violates unique constraint "authors_name_key"`.
Нарушено UNIQUE на `authors.name`.

**D4.** `INSERT INTO books (title, author_id, year) VALUES ('Test', 1, 'abc');`
Ошибка: `invalid input syntax for type integer: "abc"`.
Строка не приводится к типу INTEGER.

**D5.** `INSERT INTO authors (name, country) VALUES ('Test', repeat('P', 600));`
Ошибка: `value too long for type character varying(500)`.
Превышена длина VARCHAR(500).

**D6.** `INSERT INTO books (title, author_id) VALUES ('Orphan', 999);`
Книга добавилась, потому что на `author_id` ещё нет внешнего ключа. Это плохо: в таблице появляются книги, ссылающиеся на несуществующего автора. Нужно ограничение `FOREIGN KEY (author_id) REFERENCES authors(id)`.

## Часть E

**E2.** Первый SELECT после UPDATE внутри транзакции видит изменённые данные — все 15 книг с ценой 0. После ROLLBACK изменения отменяются, и второй SELECT возвращает 0. Транзакция позволяет откатить все изменения, если что-то пошло не так.

**E3.** `SERIAL` — автоинкрементный id. `VARCHAR` — для строк разумной длины. `NUMERIC(10,2)` — деньги без ошибок округления float. `NOT NULL` — обязательные поля. `UNIQUE` на `categories.name` — категории не повторяются. `DEFAULT` на `spent_on` и `created_at` — дата проставляется автоматически. `CHECK (amount > 0)` — расход не может быть отрицательным. `ON DELETE RESTRICT` — нельзя удалить категорию, если в ней есть расходы.