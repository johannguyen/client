# Local development and releases

Run `sh scripts/run-local.sh` and open <http://localhost:4200>. Use `PORT=4201` to change the local port. Run `sh scripts/smoke-container.sh` against the running container to verify assets over HTTP.

GitHub Actions builds the Docker image and runs the HTTP smoke test on pull requests and the default branch. The smoke test is not a replacement for end-to-end UI or feature tests. For live post management, start the [assignment backend](https://github.com/johannguyen/server) on `http://localhost:8080` as well. The frontend and backend use different host ports. The container isolates the existing, end-of-life Node toolchain to the build stage; no Node process is exposed and this is not a framework upgrade.

No hosted deployment target is configured. The normal workflow does not publish an image or change any hosting. Use **Package container (manual)** only after release approval to export an image from the default branch for a later explicit deployment.

The Angular development server listens on localhost by default. Karma tests bind to 127.0.0.1 unless you explicitly set `LISTEN_ADDR` for a trusted network. Neither service should be exposed to untrusted clients.
