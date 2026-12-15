# My CV!

This is a repository I've created to generate my CV's in a more decent way than just using .docs files.

I use [Typst](https://typst.app) to create it. The design comes from a Latex template by [Jan Küster](https://github.com/jankapunkt/latexcv), which I used before migrating to Typst.

Also, I need to give some credits to [Ale Dominguez](https://github.com/adborroto) who inspired and also guided me. He wrote [this interesting Medium article](https://medium.com/geekculture/keep-your-cv-updated-like-a-developer-using-github-actions-latex-ab9820484147).

## How this works

1. Each CV is a Typst document in the `/templates` directory. It only has content. The design is in `/lib`, and there are two to choose from: `cv.typ` (simple, one column) and `neat.typ` (with a sidebar, based on [neat-cv](https://typst.app/universe/package/neat-cv)).
2. To build in local you only need `make` and docker. There is no image to build, it uses the official Typst one (`ghcr.io/typst/typst`):
   - `make all` builds every CV.
   - `make pdf TEMPLATE=Raul-Otano.en` builds one. `make compile` and `make compile-rachel-es` are shortcuts.
   - The PDFs are saved in the `out` directory.
3. Private fields, like email and phone, are not in the templates. They use `#secret("emailraul")`, and the value comes from the `SECRETS` environment variable. Fake values are used by default. To use the real ones: `SECRETS='emailraul=...;phoneraul=...' make compile`.
4. To create the final pdf file, there is a manually triggered action (`create-pdf.yml`). Pick the template to build, and it runs the same `make` command and pushes the pdf to a private github repository, in order to keep our privacy.

## Step-by-step to create your own working repo
1. Fork this repo.
2. Create your private repository. I've named my one [`cv-private`](https://github.com/rulyotano/cv-private). Note: Need to create a branch per pdf file. I also saved my secret config here.
3. Add your Typst files in the templates directory, using one of the existing ones as base. For the info you don't want to be public use `#secret("myemail")`, for instance.
4. Configure your repository action secrets (Settings > Secrets and variables > Actions). Need to define: `API_TOKEN_GITHUB` (github token to push to the private repository) and `SECRETS` (format: `secret1=value1;secret2=value2;...;secretn=valuen`).
5. Update the `create-pdf.yml` action. Add your templates to the `options` (the template file names without the .typ extension. Note that a branch with the same name should exist in the private repo). Also set your github user, private repo and email in the "Push to private repo" step.

By doing these steps, you should be able to generate yours pdfs without even cloning the repo to your pc.

## Working with AI
[`AGENTS.md`](AGENTS.md) explains the project to AI assistants: structure, how to build, how to write content, and the rules to follow (like never committing private data or inventing experience). Claude Code reads it through `CLAUDE.md`.

## Sample image
![CV](images/cv.png)
