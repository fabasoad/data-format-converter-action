# FAQ

## What if `from` and `to` are the same?

There will not be error or any exception in this case. It is a no-op
pass-through: conversion is skipped, yq is not downloaded or installed, and
the resulting target file will be just a copy of the source file in the
`result-path` directory.

If `from` is omitted, the same applies per file: a file whose extension
already matches `to` (with `.yml` treated as `yaml`) is copied unchanged,
while files in other formats are converted as usual.

## I have "API rate limit exceeded" error

You need to pass GitHub token to the `github-token` parameter of the action in
case you have error message below.

```text
Error: API rate limit exceeded for <IP>. (But here's the good news: Authenticated requests get a higher rate limit. Check out the documentation for more details.)
```
