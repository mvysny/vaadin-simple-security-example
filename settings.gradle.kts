// Names the project, so that its distribution is vaadin-simple-security-example wherever the
// checkout sits. Without it Gradle takes the folder's name: `app` in the Docker build, and `build`
// under a Heroku buildpack such as v-herd.app's, where the Procfile names the installed start script.
rootProject.name = "vaadin-simple-security-example"
