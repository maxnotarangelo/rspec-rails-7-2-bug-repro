# README

Example app that demonstrates a bug with RSpec and Rails 7.2. I found the bug after upgrading my app from Rails 7.1 to 7.2.

When a model has an after-commit hook, if you add an attachment as part of saving an instance of the model, the hook runs twice with the default rspec setup.

This doesn't happen:
- outside of the test environment
- when using Minitest instead of RSpec (at least with their default configurations)
- on Rails 7.1

To see the test failure, install the dependencies, then run the test:

```sh
bundle install
bundle exec rspec
```

To see the test pass when you don't add the attachment, check out the previous commit and then run the test:

```sh
git checkout HEAD~1
bundle exec rspec
```