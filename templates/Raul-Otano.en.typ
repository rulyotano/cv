#import "../lib/neat.typ": contact-info, cv, event, item-pills, item-with-level, secret, social-links

#show: cv.with(
  firstname: "Raul",
  lastname: "Otaño Hurtado",
  position: "Software Engineer",
  email: secret("emailraul"),
  phone: secret("phoneraul"),
  address: "Madrid, Spain",
  links: (
    ("globe", "rulyotano.com", "https://rulyotano.com"),
    ("github", "Github", "https://github.com/rulyotano"),
    ("linkedin", "Linkedin", "https://www.linkedin.com/in/raulotanohurtado"),
    ("stack-overflow", "Stackoverflow", "https://stackoverflow.com/users/1655482"),
    ("hackerrank", "Hackerrank", "https://www.hackerrank.com/rulyotano"),
    ("medium", "Medium", "https://medium.com/@rulyotano"),
  ),
  accent: rgb(223, 93, 0),
  lang: "en",
  sidebar: [
    = About me

    Background in Computer Science. I work on solving product problems and requirements, trying to find the most suitable solutions, from design to monitoring and continuous improvement. Experienced with Distributed Systems and Microservices, knowing how to scale apps from 0 to millions of users.

    As I grow professionally, I also like helping others to grow. I'm always willing to help my teammates and offer help even if not requested. I have a great sense of ownership, that's why I'm always trying to improve our solutions, even if it is out of the scope of the task.

    = Contact

    #contact-info()

    = Languages

    #item-with-level("Spanish", 5, subtitle: "Native")
    #item-with-level("English", 4, subtitle: "Professional")
    #item-with-level("Portuguese", 4, subtitle: "Professional")

    = Activities

    #item-pills(("Swimming", "Running", "Open Source", "Fitness", "Babysitting"))

    = Social

    #social-links()
  ],
)

= Experience

#event(
  date: [May 2025 - present],
  title: [Senior Software Engineer],
  org: [Payoneer (#link("https://www.payoneer.com")[payoneer.com])],
)[
  - As part of the Money-Movement-In team, main challenges were to integrate with new external banks allowing accounts creations and in-payments processing.
  - Async services communication is key to ensure the best performance, reliability, and scalability of the system.
  - Update our codebase from legacy to a more standardized architecture. E.g., make services compatible with Docker, stateless, and integration with k8s.
]

#event(
  date: [March 2021 - May 2025],
  title: [Software Engineer II (Backend .NET)],
  org: [Docplanner (#link("https://www.docplanner.com/about-us")[docplanner.com])],
)[
  - Design, develop, test, and monitor new features to help doctors manage their patients and bookings.
  - Enhance the current code base by improving the performance, creating new tests, or doing meaningful refactoring to the code.
  - Keep the lights on by investigating and finding the root cause of problems in our platform and ensuring a fast issue resolution.
  - Had the opportunity to participate in the designing, coding, deployment, monitoring, and support of new cross-company services used by other teams.
  - Be supported and try to help everyone as much as I can by sharing my domain knowledge and experience with the final goal of helping the company and consequently its clients.
]

#event(
  date: [July 2020 - March 2021],
  title: [Senior Software Engineer for Openbank],
  org: [Mimacom Iberica (#link("https://mimacom.com/es")[mimacom.com])],
)[
  - I served as a Senior Software Developer at Openbank, a client of Mimacom. My role primarily focused on front-end development using React.js. The primary challenge was to develop a new onboarding application while adhering to best practice standards and incorporating Openbank technologies. A portion of the application required integration into the mobile app, which presented an additional challenge. I also conducted numerous job interviews for candidates interested in joining Mimacom.
]

#event(
  date: [March 2018 - June 2020],
  title: [Fullstack Software Engineer],
  org: [Consolfreight (#link("https://consolfreight.com/")[consolfreight.com])],
)[
  - I served as a full-stack engineer to successfully complete and launch the ConsolFreight web application. The primary objective of this system was to facilitate the sale of cargo routes to individuals and businesses looking to ship their goods. One of the major challenges involved translating complex industry requirements into a coherent domain definition that could be implemented in the application. I utilized a combination of technologies, including Aspnet MVC, MVC Core, ReactJs/Redux, and also played a key role in setting up CI/CD pipelines using Azure.
]

#event(
  date: [September 2016 - 2018],
  title: [Lead Frontend Software Engineer],
  org: [Solinftec (#link("https://solinftec.com/")[solinftec.com])],
)[
  - Developed the web frontend system to display agriculture field data to users. The system displays maps showing the position and status of equipment. It also provides real-time weather condition information. The system sends alerts to users when specific parameters deviate from the expected range. Users can filter and manipulate the data. One of the key challenges was integrating various technologies, such as AngularJS and Google Maps. Additionally, we successfully migrated from Google Maps to Mapbox and from AngularJS to ReactJS over time.
]

#event(
  date: [September 2014 - 2016],
  title: [Fullstack Software Engineer],
  org: [Xmovo (#link("https://www.linkedin.com/company/xmovo-group-inc/about")[xmovo.com])],
)[
  - I collaborated with the Xmovo team to develop a new social network website focused on training and fitness. This ambitious project featured a range of components, including a feeds section, notification system, chat functionality, e-commerce for training programs and memberships, live video training classes, and more. Unfortunately, the project was not successful, and the owners decided to close it.
  - Key Technologies: C\#, ASP.NET MVC 5, Entity Framework 6, AngularJS, React.js, SignalR, Domain-Driven Design (DDD), SOLID principles, and more.
]

#event(
  date: [2010 - 2013],
  title: [Freelancer and Previous jobs],
  org: [Many companies (#link("https://www.synnotech.de/")[Synotech AG], doiTTeam, #link("https://www.linkedin.com/company/vworker")[vWorker], ...)],
)[
  - During my university years, I primarily worked as a freelance developer for various companies.
  - I developed numerous WPF applications and gained proficiency in best practices and design patterns, with MVVM being a prominent example, particularly in the context of WPF and Silverlight.
  - I collaborated with colleagues to establish the doiTTeam, an initiative focused on organizing our freelance work.
  - I successfully completed a couple of projects during my internship with a specific company I was assigned to.
  - During this period, I acquired valuable skills in real-world application development, primarily focusing on .NET technologies, including C\#, WPF, Windows Forms, NHibernate, ActiveRecord, Entity Framework, various ORMs, and database systems like SQL Server and SQLite.
]

= Education

#event(
  date: [2008 - 2013],
  title: [Graduated as B.Sc. Computer Science],
  org: [#link("https://matcom.uh.cu")[Havana University]],
)[
  - I graduated with a strong foundation in Computer Science, where I gained knowledge in a wide range of subjects.
  - My coursework covered fundamental topics such as mathematics, logic, and algebra, providing a solid grounding for my studies.
  - In addition, I dug into various Computer Science-related subjects, including programming, compilers, artificial intelligence, databases, networking, optimizations, and more.
]

#event(
  date: [2020 - present],
  title: [Licenses and Certifications],
  org: [Udemy, Linkedin, HackerRank],
)[
  - Fundamentals of Network Engineering (#link("https://www.udemy.com/certificate/UC-d7e08200-8d5d-4231-9e97-16a3da161c6c/")[Udemy])
  - Fundamentals of Database Engineering (#link("https://www.udemy.com/certificate/UC-52c19127-263f-4063-b875-480e31e7462a/")[Udemy])
  - Go: The Complete Developer's Guide (Golang) (#link("https://www.udemy.com/certificate/UC-baced54d-fd43-43c6-b17d-ac9127bf4633/")[Udemy])
  - Kubernetes Mastery: Hands-On Lessons From A Docker Captain (#link("https://www.udemy.com/certificate/UC-c02a2ae9-03d2-40ec-94f3-4a1ff77cf973/")[Udemy])
  - Docker Mastery: with Kubernetes +Swarm from a Docker Captain (#link("https://ude.my/UC-1cd13819-15b9-497f-b64a-bdcf46a5486b")[Udemy])
  - Software Architecture Foundations (#link("https://www.linkedin.com/learning/certificates/bd4c1327e9f788cc7965dcded5641e21e2fbc9855374203a2f84ad7bb7910fab")[Linkedin])
  - Software Architecture: Domain-Driven Design (#link("https://www.linkedin.com/learning/certificates/e337a7bc24c5ab4bb34600bed69510b387601cc8c75df9f43c73bde385a4ef67")[Linkedin])
  - Microservices Architecture and Implementation on .NET 5 Course (#link("https://ude.my/UC-1a9390d9-ffee-4789-9c27-6bdbb35fa1f5")[Udemy])
  - Problem Solving (Intermediate) Certificate (#link("https://www.hackerrank.com/certificates/5b4c0d75cbc9")[HackerRank])
]

= Articles

#event(
  title: [Reliable Microservice Communication: Patterns That Keep Distributed Systems Sane],
  org: [#link("https://blog.rulyotano.com/articles/reliable-microservices-communication/")[link]],
)[
  - Patterns to make communication between services reliable, like idempotency, dead letter queues, circuit breakers, and the Outbox pattern, combined in a payment processing example.
]

#event(
  title: [Building a Distributed Sequence Generator with ZooKeeper and C\#],
  org: [#link("https://blog.rulyotano.com/articles/zookeeper/")[link]],
)[
  - Even if it seems simple, assigning numbers to nodes is not straightforward in the context of distributed systems and automatic scaling applications. I've implemented a very simple example of how to do it using the Zookeeper library, and in this particular case, I've created the nodes using dotnet.
]

#event(
  title: [Improving latency by 20x times!],
  org: [#link("https://blog.rulyotano.com/blog/article/improve-service-latency/")[link]],
)[
  - I wanted to share my experience improving our service latency and the steps I've taken to achieve it. As a result, the P75 Latency went down from more than 100 milliseconds to less than 6! We removed the joins from the SQL queries so we could create one specific cache to fit our needs.
]

#event(
  title: [Tree-Extended, a tool to get custom directories trees],
  org: [#link("https://blog.rulyotano.com/blog/article/tree-extended-tool")[link]],
)[
  - I wanted to show two ways to create custom directory trees by using the tree-extended tool, which I've created based on missing features in the original tree command.
]

#event(
  title: [Build Your Personal Website for Free Using React.js],
  org: [#link("https://blog.rulyotano.com/blog/article/build-your-personal-website-free-reactjs")[link]],
)[
  - I wanted to explain how I've built my personal website for free by using React.js and hosting it on GitHub Pages. So it can be easily replicated!
]

#event(
  title: [Interpolate 2D Points Using Bezier Curves in WPF (and JavaScript)],
  org: [#link("https://blog.rulyotano.com/blog/article/wpf-bezier-interpolation")[link]],
)[
  - Describe an algorithm to get Bezier curves from a set of points. This curve will pass through all the points and will have a smooth factor. In the case of the article, this is implemented in WPF, but also I've updated the article with some implementations made in JavaScript, which can be used in Web or Mobile apps based on JavaScript.
]

#colbreak()

= Open Source

#event(
  title: [Testing Envs],
  org: [#link("https://github.com/rulyotano/testing-envs")[rulyotano/testing-envs]],
)[
  - A platform to create testing environments on demand, currently in progress. Developers pick the services and branches they need, and each environment is deployed to Kubernetes with its own URL, databases, and queues, and deleted when it expires. Built with Go, Vue, Docker, and Argo CD.
]

#event(
  title: [Tree Extended],
  org: [#link("https://github.com/rulyotano/tree-extended")[rulyotano/tree-extended]],
)[
  - Tree Extended is an NPM package that can be installed globally, serving as a command-line tool for your terminal. It works seamlessly on Linux, Windows, and macOS. This tool is designed to generate text directory trees, similar to the "tree" command. What sets Tree Extended apart are its customizability features. You can tailor the output by applying filters, limiting the depth level of the tree, and choosing from a variety of character sets, including UTF-8, ASCII, or UTF-8 with icons. The project follows an automated deployment process to NPM using GitHub pipelines, ensuring accessibility to the wider developer community.
]

#event(
  title: [Tree Extended VsCode Plugin],
  org: [#link("https://github.com/rulyotano/tree-extended-vscode")[rulyotano/tree-extended-vscode]],
)[
  - This one is a Visual Studio Code (VSCode) extension that leverages the capabilities of the Tree Extended library to generate directory trees directly within the VSCode environment. This plugin streamlines the process, making it more user-friendly and accessible to everyone using VSCode for their development work. The project adopts an automated deployment process to the Visual Studio Code Marketplace, utilizing GitHub pipelines for seamless and efficient distribution.
]

#event(
  title: [Rulyotano.Crosscuting],
  org: [#link("https://github.com/rulyotano/Rulyotano.CrossCutting")[Rulyotano.CrossCutting], #link("https://github.com/rulyotano/rulyotano.crosscutting.js")[rulyotano.crosscutting.js]],
)[
  - These crosscutting libraries are my personal implementations, created during my available time. They automate the generation of NuGet packages for .NET and NPM packages for JavaScript. Within these libraries, you'll find a range of resources, including common algorithms and data structures that can be useful in various software projects. The most interesting one, in my opinion, is the #link("https://rulyotano.com/demos/bezier")[interpolation tool], implemented for both, dotnet and js. We can get a Bezier curve that passes through a set of points previously defined. Also, there is a #link("https://github.com/rulyotano/wpf-bezier-interpolation")[WPF sample application].
]

#event(
  title: [Minesweeper],
  org: [#link("https://github.com/rulyotano/minesweeper")[rulyotano/minesweeper], #link("https://minesweeper.rulyotano.com")[minesweeper.rulyotano.com]],
)[
  - This project began as a personal endeavor to create a Minesweeper game using the React.js and Redux patterns. What initially started as a simple example evolved into a fully working application. To put architectural knowledge to the test, I took on the challenge of dockerizing the application and expanded it by incorporating additional services, including a Redis database and a Traefik reverse proxy.
]

#event(
  title: [Httpd-spa Docker Image],
  org: [#link("https://github.com/rulyotano/httpd-spa")[rulyotano/httpd-spa]],
)[
  - This project provides a straightforward yet highly useful Docker image configuration. It's pre-configured to function as an Apache server specialized in serving single-page applications (SPAs). The specific challenge this image addresses is common in the context of SPAs: when SPAs manage routing internally, and the app is reloaded in sub-routes, the default httpd image attempts to locate other resources.
]
