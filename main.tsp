import "@typespec/http";

using Http;
@service(#{ title: "Widget Service" })
namespace DemoService;

model Todo {
  id: string;
  title: string;
  finished: boolean;
  message?: string;
}

model SnippetCreate {
  code: string;
}

@error
model Error {
  messages: string[];
}

model TodoCreate {
  title: string;
  finished: boolean;
  message?: string;
}

model Snippet {
  code: string;
}

@route("/todos")
@tag("Todos")
interface Todos {
  @get list(): Todo[] | Error;

  @post create(@body body: TodoCreate): Todo | Error;
  @get read(@path id: string): Todo | Error;
  @put update(@path id: string, @body body: TodoCreate): Todo | Error;
  @delete delete(@path id: string): void | Error | NotFoundResponse;
}

@route("/snippets")
@tag("Snippets")
interface Snippets {
  @post create(@body body: SnippetCreate): Snippet | Error;
  @get read(@path id: string): Snippet | Error;
  @put update(@path id: string, @body body: SnippetCreate): Snippet | Error;
  @delete delete(@path id: string): void | Error | NotFoundResponse;
}
