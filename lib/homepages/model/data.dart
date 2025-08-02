class TechnoInfo {
  final int position;
  final String name;
  final String iconImage;
  final String image;
  final String description;
  final String secondDescription;

  TechnoInfo(
    this.position, {
    required this.name,
    required this.iconImage,
    required this.image,
    required this.description,
    required this.secondDescription,
  });
}

List<TechnoInfo> technoitem = [
  TechnoInfo(1,
      name: 'Web Development',
      iconImage: 'assets/services/icons/web.png',
      image: 'assets/services/web.jpg',
      description:
          "We have a team of highly talented senior web developers who will design and develop an eye-catching website as per your interest. We provide the facility of Web Development as it is the process of developing a site that is a place for you in the digital world where you can introduce yourself and your services to different clients from different places.",
      secondDescription:
          "We understand that having a well-developed and attractive website for your business is important in order for you to succeed in the market nowadays. Because digital is the future and everything is online nowadays. Technology has its impact on public. So understanding all the factors, our mission at TechnoSofts is to provide help you complete your goal of a well-developed website.\nWe offer our services as per your needs as client’s satisfaction is matters to us the most.\n\nWe spent time to analyze and learn about your business, your customer’s point of views and we learn how you can provide them more value by your online website ubiquity.\n\nWe, At Technosofts provide web development services for you with all kinds of websites developed. Either you need an enquiry-based, E-commerce or classified website, we have it all."),
  TechnoInfo(2,
      name: 'E-Commerce Store',
      iconImage: 'assets/services/icons/ecommerce.png',
      image: 'assets/services/ecommerce.jpg',
      description:
          "E-commerce is not a specific term for any specific field, a general term that can be used for all types of E-trading. E-commerce getting more advance. Our class-leading e-commerce solutions are suitable for almost all of the businesses and can be scaled to meet individual requirements whether simple or complex. We are ready to grow your business.",
      secondDescription:
          "E-commerce is not a specific term for any specific field, a general term that can be used for all types of E-trading. E-commerce getting more advance. Our class-leading e-commerce solutions are suitable for almost all of the businesses and can be scaled to meet individual requirements whether simple or complex. We are ready to grow your business."),
  TechnoInfo(3,
      name: 'Data Analytics & Business Intelligence',
      iconImage: 'assets/services/icons/data analytics.png',
      image: 'assets/services/data-analutics-business-intelligence.jpg',
      description:
          "TechnoSofts provides Data Analytics and Business Intelligence (BI) services to turn complex data into actionable insights.",
      secondDescription:
          """ TechnoSofts provides Data Analytics and Business Intelligence (BI) services to turn complex data into actionable insights, helping businesses improve operations, spot trends, and identify new opportunities.
Why Choose TechnoSofts?
⦁	Expert Help: Data specialists simplify complex data for better decision-making.
⦁	Customized Solutions: Tailored services to improve customer satisfaction, sales, and processes.
⦁	Easy-to-Use Tools: Power BI, Tableau, and Google Analytics for clear data visualization.
⦁	Insights for Action: Reports and dashboards designed for quick decision-making.
Key Services:
⦁	Data Collection: Gathering and combining data from various sources.
⦁	Data Warehousing: Secure systems for easy data access and storage.
⦁	Business Intelligence: Real-time dashboards for fast decision-making.
⦁	Predictive Analytics: Forecasting future trends to enhance planning.
Industries Served:
⦁	Healthcare: Improving patient care and operational efficiency.
⦁	Retail: Understanding customer behavior and managing inventory.
⦁	Finance: Risk management and decision-making.
⦁	Manufacturing: Predicting equipment issues and boosting efficiency.
⦁	Education: Enhancing student performance and informed decisions.
TechnoSofts helps businesses unlock the potential of their data for growth and success.
"""),
  TechnoInfo(4,
      name: 'Cloud Solutions & integration',
      iconImage: 'assets/services/icons/integration cloud solution.png',
      image: 'assets/services/cloud-sol-integration.jpg',
      description:
          "Cloud Solutions & Integration by TechnoSofts helps businesses operate efficiently, scale seamlessly, and innovate rapidly without compromising security or performance.",
      secondDescription:
          """ Cloud Solutions & Integration by TechnoSofts helps businesses operate efficiently, scale seamlessly, and innovate rapidly without compromising security or performance.
Why Choose TechnoSofts?
⦁	In-House Team: Experts ensure flawless integration and performance.
⦁	Custom Solutions: Tailored for your unique business needs.
⦁	Data Security: High-level encryption and strict compliance standards.
⦁	Scalable Solutions: Cloud services that grow with your business.
⦁	Cost-Effectiveness: Reduce IT costs by minimizing on-premises infrastructure.
Services Offered:
⦁	Cloud Strategy & Consulting: Customized cloud roadmaps.
⦁	Cloud Migration: Seamless migration with minimal downtime.
⦁	Cloud Optimization: Optimize infrastructure for performance and savings.
⦁	Hybrid & Multi-Cloud Solutions: Leverage multiple cloud providers for flexibility.
Industries Served:
⦁	Healthcare: Secure, compliant cloud solutions.
⦁	Retail: Improve customer engagement and supply chain management.
⦁	Financial: Scalable and compliant financial solutions.
⦁	Manufacturing: Drive operational excellence and innovation.
⦁	Education: Support digital learning initiatives with cloud technology.
TechnoSofts provides end-to-end cloud services to help businesses thrive in the digital world.
"""),
  TechnoInfo(5,
      name: 'Cybersecurity Solutions',
      iconImage: 'assets/services/icons/cybersecurity.png',
      image: 'assets/services/cybersecurity-solutions.jpg',
      description:
          "Cybersecurity Solutions by TechnoSofts ensures your business stays safe from online threats by protecting important information and systems.",
      secondDescription:
          """ Cybersecurity Solutions by TechnoSofts ensures your business stays safe from online threats by protecting important information and systems.
Why Choose TechnoSofts?
⦁	Experienced Team: Experts with years of cybersecurity knowledge.
⦁	Full Protection: Comprehensive coverage for all aspects of your business.
⦁	Top Technology: Latest tools to catch and stop threats early.
⦁	Custom Plans: Tailored security solutions based on your needs.
⦁	24/7 Monitoring: Round-the-clock system surveillance for continuous protection.
Services Offered:
⦁	Risk Assessment & Management: Identifies system weaknesses and creates a plan to fix them.
⦁	Network Security: Protects your network with firewalls and secure connections.
⦁	Endpoint Protection: Secures all devices connected to your network.
⦁	Threat Intelligence: Tracks new threats to stop them before they cause harm.
Industries Served:
⦁	Healthcare: Protects patient data and ensures compliance with regulations like HIPAA.
⦁	Finance: Safeguards financial data from fraud and breaches.
⦁	Retail: Secures customer payment information.
⦁	Manufacturing: Protects data and ensures smooth operations.
⦁	Education: Secures school data and ensures regulatory compliance.
TechnoSofts offers customized, advanced cybersecurity solutions with 24/7 monitoring to keep your business secure from ever-evolving cyber threats.
"""),
  TechnoInfo(6,
      name: 'Ai Solutions',
      iconImage: 'assets/services/icons/artificial intelligence.png',
      image: 'assets/services/ai-solutions-1.jpg',
      description:
          "AI Solutions by TechnoSofts transform businesses by simplifying tasks, fostering innovation, and delivering real benefits through advanced Artificial Intelligence (AI) services.",
      secondDescription:
          """ AI Solutions by TechnoSofts transform businesses by simplifying tasks, fostering innovation, and delivering real benefits through advanced Artificial Intelligence (AI) services.
Why Choose TechnoSofts for AI Solutions?
⦁	Machine Learning Applications: Smart tools to assist with decision-making, product recommendations, and efficiency improvement.
⦁	Natural Language Processing (NLP): Tools for customer sentiment analysis, chatbots, and information extraction to enhance customer service.
⦁	Computer Vision: Advanced systems to analyze images/videos, identify objects, and enhance security and quality checks.
⦁	AI-Powered Automation: Automation of repetitive tasks to improve workflow and reduce costs.
AI Services Offered:
⦁	Predictive Analytics: Anticipate trends to support decision-making.
⦁	Customer Insights: Understand customer behavior to deliver personalized experiences.
⦁	Process Automation: Simplify complex tasks and reduce errors.
⦁	AI in Healthcare: Improve diagnostics, patient care, and efficiency.
Industries Served:
TechnoSofts provides AI solutions for healthcare, finance, retail, manufacturing, and more, addressing specific industry needs and promoting growth.
TechnoSofts' AI experts deliver custom, high-quality solutions that help businesses thrive through innovation and automation.
"""),
  TechnoInfo(7,
      name: 'Mobile Application',
      iconImage: 'assets/services/icons/mobile.png',
      image: 'assets/services/mobile.jpg',
      description:
          "Mobile Application development is one of the main services in IT field, So TechnoSofts will develop both IOS and Android Application with attractive design for you. We have a dedicated team of both IOs and Android developers who are ready to convert your idea/imagination into reality. we develop Hybrid application that can operate on android, and IOS with efficiency.",
      secondDescription:
          "Get feature creative and unique mobile applications developed by our dedicated application developers for your business. We, at TechnoSofts provides you all the services of Application development. We develop Android, IOS and hybrid applications. Our main goal is to create, design, test and provide best application services to our clients as per their need.\n\nMobile Application development have played a very important role in industry to grow one’s\nbusiness as you can get everything in your mobile phone. Mobile application have made mobile phones a complete powerhouse. The evolution of technology not only made our lives better but also saved valuable time of our life."),
  TechnoInfo(8,
      name: 'Graphic Designing',
      iconImage: 'assets/services/icons/graphic.png',
      image: 'assets/services/graphic.jpg',
      description:
          "Design is the most important thing when it comes to promote and launch your business. AtTechnoSofts, we have a highly creative graphic designer who will create all sorts of unique designs for you. We develop an engaging design strategy that will turn your brand on. Graphic designing is becoming more visible and prevalent in our lives and culture.",
      secondDescription:
          "We often buy a product because we like its packaging, the designs and illustration upon it. We often visit a website and start scrolling through it because we like the way website is being presented to us, we also often attracted to cloths because of their designs upon them. All these things are result of a Good graphic work that make it possible for your business to attract customers and make buy things from you or doing business with you. We at TechnoSofts provide you graphic designing services and we know that graphics is the visual representation of ideas in pictures and conveying your message in the form of a picture. Graphic Designing required a lot of dedication and creativity, and our graphic designing team at TechnoSofts has it all.\n\nWe offer diverse range of graphic work like logo designing, pdf catalogues, print design service, art & illustration, banner/poster/flyer and products and merchandise design services at TechnoSofts."),
  TechnoInfo(9,
      name: 'Business PDF Catalog',
      iconImage: 'assets/services/icons/catalog.png',
      image: 'assets/services/catalog.jpg',
      description:
          "We offer services of business pdf catalog. Our integrated approach to catalog design brings planning, creative art direction, product photography and e-commerce integration. Our expert graphic designers produce excellent pdf catalogs that demonstrate the actual meaning of your business to your customers. Whatever it takes, we make every take best.",
      secondDescription:
          "We offer services of business pdf catalog. Our integrated approach to catalog design brings planning, creative art direction, product photography and e-commerce integration. Our expert graphic designers produce excellent pdf catalogs that demonstrate the actual meaning of your business to your customers. Whatever it takes, we make every take best."),
  TechnoInfo(
    10,
    name: 'Video Making',
    iconImage: 'assets/services/icons/video.png',
    image: 'assets/services/video.jpg',
    description:
        "We provide complete digital marketing and video production services. Just let us know what you need and leave the rest to us. We provide on-location camera crew, post-production assistance, animated videos, directorial assistance, and scripts all at TechnoSofts. Every business has a story to tell, it can be for a client, for an employee, etc.",
    secondDescription:
        "The idea of Video advertisement is one of the best ideas for you to grow your business and increase traffic to your business. Videos are important for your business to grow and it’s branding. Did you know the facts that adults in the whole world spends an average of 5-6 hours a day watching videos? That’s how big impact videos have in the whole worlds. TechnoSofts provides you best services and solutions for video advertisement that fit your business.\nLet us tell you some benefits of using video advertisement services, so that you can know how you can benefit your business and how video advertisement can help your business.",
  ),
  TechnoInfo(11,
      name: 'Accounting Software',
      iconImage: 'assets/services/icons/accounting.png',
      image: 'assets/services/accounting.jpg',
      description:
          "A personal and small-business financial accounting software, licensed under GNU/GPL and available for Linux, Windows, Mac OS X, BSD, and Solaris.",
      secondDescription:
          "Desktop application is one of core strengths of our Company. Desktop application is a type of software that can be run offline. Desktop application development is user-friendly, stable and responsive, and it also performs very much better than web applications. Desktop application always make it possible to beat web application due to their offline availability which means they don’t need a connection to a web browser in order to run.\n\nWe at TechnoSofts provides high-end desktop Softwares. We provide multiple type of desktop applications at TechnoSofts. Having rich technical expertise, years of experience and deep knowledge & understanding the low level desktop operating system, we provide all kinds of desktop applications services."),
  TechnoInfo(12,
      name: 'Hospital Management Software',
      iconImage: 'assets/services/icons/hospital.png',
      image: 'assets/services/hospital.jpg',
      description:
          "We at TechnoSofts provide you with the best management software. These can be desktop-based as well as web-based management Softwares. We focus on quality services and solutions. However, there is an incredible need for software development arising for desktop applications. We provide all the functionalities needed for hospital management.",
      secondDescription:
          "We at TechnoSofts provide you with the best management software. These can be desktop-based as well as web-based management Softwares. We focus on quality services and solutions. However, there is an incredible need for software development arising for desktop applications. We provide all the functionalities needed for hospital management."),
  TechnoInfo(13,
      name: 'Medical Store Software',
      iconImage: 'assets/services/icons/medical.png',
      image: 'assets/services/medical.jpg',
      description:
          "We provide versatile, integrated inventory control, point of sale and accounting package designed for medical equipment and supply store software. We help you keep accurate records of your supplies, customers and equipment with quick and simple look-up. We are best at providing desktop-based software solutions and always available for you.",
      secondDescription:
          "We provide versatile, integrated inventory control, point of sale and accounting package designed for medical equipment and supply store software. We help you keep accurate records of your supplies, customers and equipment with quick and simple look-up. We are best at providing desktop-based software solutions and always available for you."),
  TechnoInfo(14,
      name: 'SEO Optimization',
      iconImage: 'assets/services/icons/seo.png',
      image: 'assets/services/seo.jpg',
      description:
          "TechnoSoft caters to clients who require an intensive, full-service approach to search engine marketing our ultimate goal is to get our clients more visitors and higher conversion of sales. We ensure to make your website really visible in the search engine results by placing appropriate keywords, and web design that affects your income, sales, and promotion",
      secondDescription:
          "Our mission is to grow your online business and increase your visibility.\nYou want your business to generate revenue and increase visibility on search engines?\nDon’t worry we have got you. We at technosofts provide All SEO services to help you increase visibility of your business on all search engines."),
  TechnoInfo(15,
      name: 'Google Ads',
      iconImage: 'assets/services/icons/google.png',
      image: 'assets/services/google.jpg',
      description:
          "We manage Google Ads accounts for your business. We at TechnoSofts target the keywords that will drive users to your site. We use highly focused keywords that determine the most cost-effective approach to obtain customers searching precisely for what you are looking for. We provide best Google Ads services at TechnoSofts.",
      secondDescription:
          "We manage Google Ads accounts for your business. We at TechnoSofts target the keywords that will drive users to your site. We use highly focused keywords that determine the most cost-effective approach to obtain customers searching precisely for what you are looking for. We provide best Google Ads services at TechnoSofts."),
  TechnoInfo(16,
      name: 'Social Media Marketing',
      iconImage: 'assets/services/icons/social.png',
      image: 'assets/services/social.jpg',
      description:
          "Social media is an important part of your business marketing strategy. Social platforms help you connect with your customers, increase awareness of your product, and increase your earnings and sales. We provide e full range of SMM services bounding in popular social media platforms, content generation, creatives ideation, social branding techniques.",
      secondDescription:
          "Digital marketing has a great importance in the growth of a business. As we all know everything is digital these and digital is the future, so people are adapting digital technology so fastly. Thus in this era of technology, you should have to adapt new strategies for your business growth as well. We provide web marketing services to give you exposure that your business deserve.\nPeople nowadays prefer to find out things at their footstep instead of going out. So we at TechnoSofts, will help you grow your business by increasing visibility on Social media. We make your brand visible to right customers at right time and screen. Our expert social media specialist have always provide winning solutions and helped many of our clients to engage with customers and increasing business, they want to do same for you."),
  TechnoInfo(17,
      name: 'School/College Management Software',
      iconImage: 'assets/services/icons/school.png',
      image: 'assets/services/school.jpg',
      description:
          "We provide windows desktop-based services to our clients worldwide. We offer a vast array of features including administration tools dealing with finance, staff management, payroll, invoicing, departments, and schedules. Gibbon also provides teaching tools including grade books, rubrics, assessments, planner tools, and library catalogs,and provides assessment access for parents",
      secondDescription:
          "We provide windows desktop-based services to our clients worldwide. We offer a vast array of features including administration tools dealing with finance, staff management, payroll, invoicing, departments, and schedules. Gibbon also provides teaching tools including grade books, rubrics, assessments, planner tools, and library catalogs,and provides assessment access for parents"),
  TechnoInfo(18,
      name: 'Online buying and Selling Website',
      iconImage: 'assets/services/icons/online.png',
      image: 'assets/services/online.jpg',
      description:
          "We provide one of the best online and selling services. TechnoSofts provide best wholesale services in Sialkot and is one of the best Wholesale service providers. We provide our services in new ways to inform, entertain, and connect our customers in their homes or on the go. Our customers inspire us, and they’ve been at the heart of how we invent and evolve our products.",
      secondDescription:
          "We provide one of the best online and selling services. TechnoSofts provide best wholesale services in Sialkot and is one of the best Wholesale service providers. We provide our services in new ways to inform, entertain, and connect our customers in their homes or on the go. Our customers inspire us, and they’ve been at the heart of how we invent and evolve our products."),
  TechnoInfo(19,
      name: 'Domain and Hosting',
      iconImage: 'assets/services/icons/domain.png',
      image: 'assets/services/domain.jpg',
      description:
          "We have the most reliable and affordable hosting and domain plans for your business with round-the-clock customer support. Stay focused on your core business; let us take care of your software problems. We accomplish technical support tasks with a combination of experience and efficiency.",
      secondDescription:
          "We have the most reliable and affordable hosting and domain plans for your business with round-the-clock customer support. Stay focused on your core business; let us take care of your software problems. We accomplish technical support tasks with a combination of experience and efficiency."),
];
