FROM node:24-bookworm-slim AS node
FROM ruby:3.3-bookworm

# Use the same build tools as the Pages workflow.
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && groupadd -g 1000 vscode \
    && useradd -m -u 1000 -g vscode vscode

WORKDIR /usr/src/app
COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v 2.6.9 --no-document && bundle install

USER vscode
CMD ["npm", "run", "serve:docker"]
