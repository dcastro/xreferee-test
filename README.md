After running `setup-repo.sh`, this repo will contain:

|               file                |                                    description                                    |
| --------------------------------- | --------------------------------------------------------------------------------- |
| tracked-not-ignored.md            | A file that has been committed                                                    |
| tracked-ignored.md                | A file that has been committed, and then added to .gitignore                      |
| tracked-not-ignored-index-only.md | A file that has been committed, and then deleted (but the deletion wasn't staged) |
| untracked-not-ignored.md          | A file that has not been staged                                                   |
| untracked-ignored.md              | A file that has not been staged, and was added to .gitignore                      |


Additionally, `tracked-not-ignored.md`:
* Contains a reference `@(ref:broken-index-and-working-tree)` that was committed and still exists on disk
* Contains a reference `@(ref:broken-index-only)` that was committed but no longer exists on disk
* Contains a reference `@(ref:broken-working-tree-only)` that exists on disk but was not staged
