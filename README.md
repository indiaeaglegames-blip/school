# SciSphere | Virtual Labs for Learning Science

A responsive, low-bandwidth learning website for high school students. The eight subject pathways are Physics, Chemistry, Biology, Mathematics, History, Yoga, Sports, and Robotics. Each pathway includes five modules, lesson explanations, key points, activities, module knowledge checks, project challenges, and a glossary.

## Included

- 40 subject modules with 120 lesson activities.
- Six lightweight interactive labs: Ohm’s Law, pH Explorer, Cell Explorer, Gentle Breathing Awareness, Reaction-Time Mini Test, and Robot Path Planning.
- Lesson completion and quiz scores saved in this browser’s local storage. Progress does not sync to other devices.
- Responsive mobile navigation, keyboard access for subject cards and lab controls, and reduced-motion support.
- Contact form that opens a draft in the visitor’s email app addressed to **djs07760@gmail.com**. The website cannot confirm sending or delivery.
- Suggestion box saved only in the current browser under `urx96-suggestions`. It is not sent to the team or visible from other devices.

## Run locally

1. Keep `index.html`, `style.css`, `content.js`, and `script.js` together.
2. Open `index.html` in a current browser. For consistent local storage behavior, run a static server from this folder:

   ```sh
   python -m http.server 8000
   ```

3. Visit `http://localhost:8000`. The static server supports local learning features. Authentication and account deletion use the hosted Supabase project; add any local redirect URL to Supabase Auth URL configuration before testing email links locally.

No package install or build step is needed. The styles use system-font fallbacks. The site loads the Supabase JavaScript client from a CDN for account features.

## Accounts (Supabase Auth)

The website connects to the **SciSphere** Supabase project in the Mumbai region (`ap-south-1`). The browser uses the project's public URL and publishable key from `auth-config.js`. A publishable key is intended to be public; never put a Supabase secret or database password in browser code or GitHub.

Registration, login/logout, email verification, password reset, the personal dashboard, the local-progress privacy control, and confirmed account deletion use Supabase Auth. Verification and reset links return to the website, so configure the Supabase Auth URL settings with Site URL `https://school-one-sable.vercel.app` and redirect URL `https://school-one-sable.vercel.app/**`. Add a local development URL separately if you test email links locally. Configure a trusted SMTP sender if verification and reset messages must reach student inboxes reliably.

Account deletion runs through the deployed Supabase Edge Function `delete-account`; its source is `supabase/functions/delete-account/index.ts`. The function requires an authenticated user session and deletes only the caller's account. Its elevated Supabase credentials stay inside the Edge Function environment; no service key is needed in Vercel or in the website source.

To deploy future function changes with the Supabase CLI, initialize/link the project as needed, then run `supabase functions deploy delete-account`. Do not commit any local environment files. The site keeps lesson progress and suggestions in browser Local Storage; they do not sync across devices. Deleting an account does not delete those browser-local records.

## Contact and suggestions

The contact form validates the required email, subject, and message, then prepares a `mailto:` draft. The visitor must review and send it. No frontend API key or password is used, and the site does not report delivery success. The project email is linked in the contact section and footer.

The suggestion form validates a non-empty message and stores the optional name/email, user type, category, rating, and date locally. A thank-you message states that the suggestion remains on this device and has not been sent to the team. Clearing browser storage can erase it. This prototype has no shared database, admin page, or cross-device review.

For shared submissions later, connect a backend or hosted form service, add server-side validation and spam protection, describe privacy and retention, and protect any team review page with real authentication and server-side authorization. Never put service keys in browser code.

## Hosting

Deploy the folder containing `index.html` to a static HTTPS host such as GitHub Pages, Netlify, or Vercel. There is no build command; the publish directory is the folder containing `index.html`. The current GitHub Pages address is <https://indiaeaglegames-blip.github.io/school/>. Keep `style.css`, `content.js`, and `script.js` next to `index.html` when uploading. A custom domain can be connected through the host’s domain settings.

## Educational safety and limits

All simulations are simplified learning models. The breathing animation is not instruction to hold or force a breath and is not medical advice. The reaction-time activity is an on-screen mini test, not a sports assessment. The robot path activity does not control hardware. Real yoga or sports activity should be optional, adapted, and appropriately supervised. Real robotics and chemistry work must follow teacher direction, equipment documentation, protective measures, and local safety rules.

## Customize

Edit `content.js` to add or revise subjects. Each subject has `outcomes`, `modules`, `projects`, and `glossary`; lessons include `title`, `content`, `points`, and `activity`. Keep subject IDs unique and add a matching accent color and tint in `script.js`.

## Support, problem reports, reviews, and status tracking

The support area includes an FAQ, a problem report form, locally saved reviews and ratings, and a reference lookup. The problem report and review forms use browser Local Storage. Each saved report gets a reference number; the tracker can find it only in the same browser profile and on the same device. It shows the local save date, not a team response or review status. Suggestions also receive a reference number for this lookup.

The Email the project team link opens a pre-addressed email draft to **djs07760@gmail.com**. The visitor must send the email. The site cannot confirm delivery. No support submissions, reviews, or suggestions are publicly visible or shared with the project team in this prototype. Clearing browser storage can remove local records.

To enable real cross-device support and feedback tracking, replace the local-storage handlers with a backend or hosted form service. Store records server-side, return opaque reference IDs, and expose status updates only through an authenticated support dashboard or a protected user lookup. Add consent, retention, access controls, server-side validation, rate limiting, and spam protection before collecting real student data.

## Branding

The website brand is SciSphere, with a text-based wordmark and a lightweight SVG favicon. The tagline is “Explore Science. Experiment. Discover.” Internal browser storage key names retain their original identifiers so returning learners do not lose locally saved progress or suggestions.

## Run with Docker

Build and run the website in a local Nginx container, open it at `http://localhost:8080`, and optionally publish it to Docker Hub. Follow the complete [Week 3 Docker guide](docs/docker.md). The image uses the root `Dockerfile` and excludes Git metadata and local environment files with `.dockerignore`.

## GitHub Actions CI

The workflow in [`.github/workflows/docker-ci.yml`](.github/workflows/docker-ci.yml) runs on pushes to `main`, pull requests targeting `main`, and manual dispatches. It checks out the repository, builds the Docker image, starts a container, and requests the homepage to confirm the site returns HTTP 200 and contains the SciSphere title. The container is stopped when the check finishes.

This pipeline needs no credentials or GitHub secrets because it builds and tests locally on the GitHub-hosted runner. If a later workflow needs credentials, store them as GitHub Actions secrets and reference them through the workflow environment; never commit passwords, access tokens, or private keys.
